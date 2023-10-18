From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:30:02 +0000
Message-ID: <261745.rc1362983302@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362970688@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362970688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362983302
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torrentstream/package.nix b/pkgs/by-name/to/torrentstream/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "torrentstream";
> +  version = "1.0.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "trueromanus";
> +    repo = "TorrentStream";
> +    rev = version;
> +    sha256 = "sha256-41zlzrQ+YGY2wEvq4Su/lp6lOmGW4u0F37ub2a3z+7o=";

done
