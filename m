From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run logseq 10.5
Date: Fri, 02 Feb 2024 12:27:43 +0000
Message-ID: <285773.c1923708217@nixpkgs.nixlore.dev>
In-Reply-To: <285773@nixpkgs.nixlore.dev>
References: <285773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285773#issuecomment-1923708217
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cant reproduce

```
nix run nixpkgs#logseq
```


![image](https://github.com/NixOS/nixpkgs/assets/12160/85fdc8b3-0ae7-4093-a0f6-1c4e71a53b70)

Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.14, NixOS, 24.05 (Uakari), 24.05.20240202.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
