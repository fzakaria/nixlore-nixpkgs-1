From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2.1
Date: Sun, 09 Jun 2024 23:40:36 +0000
Message-ID: <302861.rc1632430380@nixpkgs.nixlore.dev>
In-Reply-To: <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
References: <302861@nixpkgs.nixlore.dev> <302861.patch.e9bc776c6b77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302861#discussion_r1632430380
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paperjam/package.nix b/pkgs/by-name/pa/paperjam/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "paperjam";
> +  version = "1.2";
> +
> +  src = fetchgit {
> +    url = "git://git.ucw.cz/paperjam.git";
> +    # this is v1.2 + build fix

then you should use the unstable format for version
