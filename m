From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2gokdriveclient: init at 0.0.0.1-unstable-2025-09-10
Date: Thu, 15 May 2025 16:56:19 +0000
Message-ID: <400046.rc2091617861@nixpkgs.nixlore.dev>
In-Reply-To: <400046.rc2089713579@nixpkgs.nixlore.dev>
References: <400046@nixpkgs.nixlore.dev> <400046.rc2089713579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400046#discussion_r2091617861
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2gokdriveclient/default.nix b/pkgs/applications/networking/remote/x2gokdriveclient/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  qtbase,
> +  qtx11extras,
> +  qttools,
> +  zlib,
> +  gnumake,
> +}:
> +
> +stdenv.mkDerivation rec {

There is no perfect answer for this, as this is still being discussed in #387072. The way I review it (and I think that's a way most people agree on) is when there is a substantial change to a package, i.e. adding it or refactor it, I'd like it to be changed. When there is just a version update, it very much feels like annoying contributors to do a change that isn't in scope of their PR.

If you would like to do a PR that changes this for other packages, I think it's a welcome change.
