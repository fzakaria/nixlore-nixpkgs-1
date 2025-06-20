From: "marsiwiec" <marsiwiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Fri, 20 Jun 2025 08:28:15 +0000
Message-ID: <418212.c2990257977@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2990257977
X-GitHub-Login: marsiwiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here, only working after the overlay workaround

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`
 ```
