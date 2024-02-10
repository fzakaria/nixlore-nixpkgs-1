From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sat, 10 Feb 2024 14:21:49 +0000
Message-ID: <287646.c1937019066@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-1937019066
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue and same error. Only difference was I couldn't switch TTY while it was stuck. I am able to press the power for a graceful shutdown.


```
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.4, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/snp5f95xhkz89kdw9703kana3m6xfd0a-source`

```
