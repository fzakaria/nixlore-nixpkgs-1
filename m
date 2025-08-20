From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: 2.4.1 -> 2.5.0
Date: Wed, 20 Aug 2025 16:30:34 +0000
Message-ID: <421920.rc2288701813@nixpkgs.nixlore.dev>
In-Reply-To: <421920.rc2288568560@nixpkgs.nixlore.dev>
References: <421920@nixpkgs.nixlore.dev> <421920.rc2288568560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421920#discussion_r2288701813
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -8,6 +8,7 @@
>    fuse3,
>    lzip,
>    patch,
> +  protobuf_27,

I think is due to me overriding Protobuf. It's best I wait for Buildstream 2.6.0 to be released, where I wouldn't have to do this anymore.
