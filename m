From: "emhamm" <emhamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-db-config service fails, wrong database.yml layout
Date: Wed, 10 Jan 2024 09:50:39 +0000
Message-ID: <280004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280004
X-GitHub-Login: emhamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
after applying the latest update for gitlab from the 23.11-release channel gitlab can not be started. 
```
gitlab-db-config[4076162]: ERROR: This installation of GitLab uses unsupported 'config/database.yml'. The `main:` database needs to be defined as a first configuration item instead of `ci`
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a running gitlab instance running on NixOS 23.11-release
2. Apply commit 9f9b8ec1d996841ba442db6e5f324dad0f3a6c6c
3. see gitlab-db-config error `ERROR: This installation of GitLab uses unsupported 'config/database.yml'`

### Expected behavior
gitlab succeeds to start

### Screenshots
None

### Additional context
Add any other context about the problem here.

### Notify maintainers
@yayayayaka 
@tomsiewert 

### Metadata
working state
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.71, NixOS, 23.11 (Tapir)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(user): `"nixpkgs"`
 - channels(root): `"nixos-20.09.4407.1c1f5649bb9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280004
