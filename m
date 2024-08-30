From: "yurigba" <yurigba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container toolbox not running
Date: Fri, 30 Aug 2024 16:41:21 +0000
Message-ID: <327654.c2321939552@nixpkgs.nixlore.dev>
In-Reply-To: <327654@nixpkgs.nixlore.dev>
References: <327654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327654#issuecomment-2321939552
X-GitHub-Login: yurigba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that I have this issue too.

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240731.9f918d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/7v6l2v247fmdgfpbs3w91mf6rinai4yk-source`
