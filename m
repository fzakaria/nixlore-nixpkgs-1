From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-assistant: Support for Python 3.12.8 is being removed
Date: Wed, 08 Jan 2025 18:05:26 +0000
Message-ID: <372194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372194
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When started, home assistant produces a notification with these contents:

> Support for Python 3.12.8 is being removed
> :warning: This stops working in version 2025.2. Please address before upgrading.
> Support for running Home Assistant in the current used Python version 3.12.8 is deprecated and will be removed in Home Assistant 2025.2. Please upgrade Python to 3.13 to prevent your Home Assistant instance from breaking.


## Steps To Reproduce

Steps to reproduce the behavior:

1. Install HA
2. Run and view warning in HA's web interface's settings

## Expected behavior

No python deprecation warning shown

## Screenshots

![image](https://github.com/user-attachments/assets/a458952e-1b69-4bd9-9958-d727896cff49)

## Metadata

`nix-shell -p nix-info --run "nix-info -m"`:

```
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05beta733374.8f3e1f807051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

## Additional comments

I don't understand nix well enough to know if this is the root of it:

https://github.com/NixOS/nixpkgs/blob/76ee9e9d24c302671dbe743f3cc58248b29aa583/pkgs/servers/home-assistant/pytest-homeassistant-custom-component.nix#L24

## Notify maintainers

@fabaff @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372194
