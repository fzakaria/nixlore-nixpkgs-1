From: "NanuIjaz" <NanuIjaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails
Date: Fri, 23 Feb 2024 11:14:36 +0000
Message-ID: <290772.c1961143230@nixpkgs.nixlore.dev>
In-Reply-To: <290772@nixpkgs.nixlore.dev>
References: <290772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290772#issuecomment-1961143230
X-GitHub-Login: NanuIjaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.3`
 - channels(root): `"nixpkgs-22.11"`
 - nixpkgs: `/home/ijaz/.nix-defexpr/channels/nixpkgs`
