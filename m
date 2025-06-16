From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx: override oneDNN
Date: Mon, 16 Jun 2025 07:37:34 +0000
Message-ID: <416821.rc2149249143@nixpkgs.nixlore.dev>
In-Reply-To: <416821.rc2149187195@nixpkgs.nixlore.dev>
References: <416821@nixpkgs.nixlore.dev> <416821.rc2149187195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416821#discussion_r2149249143
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneDNN_2/package.nix b/pkgs/by-name/on/oneDNN_2/package.nix
> @@ -1,53 +0,0 @@
> -{

So that we don't need to add an alias with `throw` and it will still show up in hydra
