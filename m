From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] redwax-tool: 0.9.1 -> 0.9.7
Date: Fri, 13 Dec 2024 05:37:09 +0000
Message-ID: <360341.rc1883324949@nixpkgs.nixlore.dev>
In-Reply-To: <360341.rc1882906447@nixpkgs.nixlore.dev>
References: <360341@nixpkgs.nixlore.dev> <360341.rc1882906447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360341#discussion_r1883324949
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
> @@ -1,19 +1,19 @@
> [...]
>    pname = "redwax-tool";
> -  version = "0.9.1";
> +  version = "0.9.7";
>  
>    src = fetchsvn {
>      url = "https://source.redwax.eu/svn/redwax/rt/redwax-tool/tags/redwax-tool-${version}/";
> -    sha256 = "sha256-MWSB1AkkRS18UUHGq8EWv3OIXPSVHpmrdD5Eq1VdbkA=";
> +    sha256 = "sha256-fill-me-in";

The hash is used as parameter to fetchsvn. It is computed by checking out the redwax source at a specific version and hashing all files.

You can get the right hash by putting in `sha256 = lib.fakeHash;`, running the build and then copying the hash from the error message.
