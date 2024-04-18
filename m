From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordpass: init at 5.19.3
Date: Thu, 18 Apr 2024 23:42:56 +0000
Message-ID: <304807.rc1571516629@nixpkgs.nixlore.dev>
In-Reply-To: <304807.rc1571033656@nixpkgs.nixlore.dev>
References: <304807@nixpkgs.nixlore.dev> <304807.rc1571033656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304807#discussion_r1571516629
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    pname = "nordpass";
> +
> +    inherit version;
> +
> +    # determine from
> +    # curl -H 'Snap-Device-Series: 16' http://api.snapcraft.io/v2/snaps/info/nordpass
> +    src = fetchurl {
> +      url = "https://api.snapcraft.io/api/v1/snaps/download/00CQ2MvSr0Ex7zwdGhCYTa0ZLMw3H6hf_178.snap";

Not sure by "reproducible". As far as I can tell that is a content based hash. That URL will be the same for this version of the application. Couldn't find a spec on this tho.
