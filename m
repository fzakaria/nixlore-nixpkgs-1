From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Tue, 15 Oct 2024 15:05:57 +0000
Message-ID: <347315.c2414201025@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2414201025
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you see if `system.swtich.enableNG = false` fixes the issue? we recently replaced `switch-to-configuration` with a rust reimplementation and there might be bugs

@arianvp  I get the `error: The option 'system.swtich' does not exist. Definition values:`

```text
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```
