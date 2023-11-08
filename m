From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot backup Snipe-IT `ZipArchive::close(): Can't open file: Permission denied.`
Date: Wed, 08 Nov 2023 12:36:42 +0000
Message-ID: <266259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266259
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot backup Snipe-IT

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Snipe-IT as a service
2. Run `snipe-it snipeit:backup`

### Expected behavior
Backup should be created and placed in `/var/lib/snipe-it/storage/app/backups`.

### Screenshots
https://github.com/NixOS/nixpkgs/assets/8790386/b4e8fff1-08f5-4551-aed7-03361dbdd6af

### Additional context

`snipe-it backup:run --only-db` works.
Running `php artisan backup:run` as `root` in `/nix/store/a817jmixzrwc1q67aqgpmpwbapab6s1q-snipe-it` works only when I use `--only-files`.

### Notify maintainers
@yayayayaka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.05 (Stoat), 23.05.20231108.46da873`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266259
