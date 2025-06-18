From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.migraphx: override oneDNN
Date: Wed, 18 Jun 2025 05:42:06 +0000
Message-ID: <416821.rc2153688283@nixpkgs.nixlore.dev>
In-Reply-To: <416821.rc2149187195@nixpkgs.nixlore.dev>
References: <416821@nixpkgs.nixlore.dev> <416821.rc2149187195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416821#discussion_r2153688283
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneDNN_2/package.nix b/pkgs/by-name/on/oneDNN_2/package.nix
> @@ -1,53 +0,0 @@
> -{

There should be an alias for removed packages, per https://github.com/NixOS/nixpkgs/tree/master/pkgs#steps-to-remove-a-package-from-nixpkgs
