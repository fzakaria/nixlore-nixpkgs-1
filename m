From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.2
Date: Mon, 08 Jul 2024 15:06:14 +0000
Message-ID: <325099.rc1668818140@nixpkgs.nixlore.dev>
In-Reply-To: <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
References: <325099@nixpkgs.nixlore.dev> <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325099#discussion_r1668818140
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,88 @@
> +{ buildNpmPackage

Use `nixfmt` (rfc)

optional: order alphabetically
