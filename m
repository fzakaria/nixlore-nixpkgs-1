From: "grgi" <grgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Sun, 17 Nov 2024 18:29:10 +0000
Message-ID: <341014.rc1845555416@nixpkgs.nixlore.dev>
In-Reply-To: <341014.rc1845471313@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.rc1845471313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1845555416
X-GitHub-Login: grgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  stdenv,

Thanks, I've removed both.
