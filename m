From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Sun, 02 Jun 2024 17:06:50 +0000
Message-ID: <289690.rc1623568508@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623434161@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623434161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1623568508
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/make-texinfo.nix b/pkgs/development/tools/misc/texinfo/make-texinfo.nix
> @@ -0,0 +1,132 @@
> +{

[Previously @AndersonTorres requested](https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1494454951) `common.nix` to be renamed to `make-texinfo.nix`. Is there some formalised guidance, e.g. in a README, on this?
