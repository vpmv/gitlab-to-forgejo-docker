Gitlab to Forgejo Migration - Docker Container
---

Docker Compose implementation of [Gitlab to Forgejo](https://github.com/GEANT/gitlab-to-forgejo) migration script.

This zero-effort Docker project can easily be run within the host machine.

# About

The migration script supports migration of:

- Repositories & Wiki (fork status is lost)
- Users (no profile pictures)
- Groups
- Public SSH keys

The script supports at least: 
- Gitlab Version 17.2.1
- Forgejo Version 13 (**current**)

The script relies on [pyforgejo](https://codeberg.org/harabat/pyforgejo) version 1.x. 
This requirement is fixed during build.

# Usage

## Init
Create your own version of `.migrate.ini`, using a permissive user and token for both Gitlab and Forgejo.
```shell
cp .migrate.ini.dist .migrate.ini
```

### Setup Local domain & DNS

When running the container from within the host itself, and you're behind a local domain,
add the correct DNS configuration within the compose override.
```shell
cp docker-compose.override.yml.dist docker-compose.override.yml
```

## Run the migration command

```shell
docker compose run --rm migrate --help

# Migrate all types
docker compose run --rm migrate --all
```

To run an alternate script, change the entrypoint, e.g.:
```shell
 docker compose run --rm --entrypoint python3 migrate create_push_mirrors.py --help
```
