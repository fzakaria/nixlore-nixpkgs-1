From: "bitscoper" <bitscoper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: social-engineer-toolkit Encounters "invalid escape sequence" Syntax Warnings
Date: Fri, 03 Jan 2025 14:25:54 +0000
Message-ID: <370621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370621
X-GitHub-Login: bitscoper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the Bug

Terminal shows me:
```
/nix/store/crhvp7hpq7qnnw7z5bbvxysd2jqiyh6w-social-engineer-toolkit-8.0.3/share/social-engineer-toolkit/src/core/setcore.py:1358: SyntaxWarning: invalid escape sequence '\d'
  a = re.search("\d+/%s" % (flag), stdout_value)
/nix/store/crhvp7hpq7qnnw7z5bbvxysd2jqiyh6w-social-engineer-toolkit-8.0.3/share/social-engineer-toolkit/src/core/setcore.py:1853: SyntaxWarning: invalid escape sequence '\.'
  p = re.compile("^([0-9]{1,3}\.){0,3}[0-9]{1,3}(/[0-9]{1,2}){1}$")
```

## Steps to Reproduce

Steps to reproduce the behavior:

1. Install `social-engineer-toolkit`.
2. Run both `setoolkit` and `sudo setoolkit`.

## Expected Behavior

This should not happen or I don't know what should be the exact behavior.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05beta729683.88195a94f390`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify Maintainers

@emilytrau 

---

Note for Maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370621
