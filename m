From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bulloak: 0.5.4 -> 0.6.1
Date: Fri, 05 Jan 2024 07:25:14 +0000
Message-ID: <278659.rc1442567108@nixpkgs.nixlore.dev>
In-Reply-To: <278659.patch.31cb1b07c9fa@nixpkgs.nixlore.dev>
References: <278659@nixpkgs.nixlore.dev> <278659.patch.31cb1b07c9fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278659#discussion_r1442567108
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulloak/package.nix b/pkgs/by-name/bu/bulloak/package.nix
> @@ -1,24 +1,52 @@
> [...]
> +    };
> +    aarch64-linux = fetchurl {
> +      url = "https://github.com/nikitastupin/solc/blob/923ab4b852fadc00ffe87bb76fff21d0613bd280/linux/aarch64/list.json";
> +      hash = "sha256-bqLP2XIEX8xi/6gO1guUdh7WuAf+aAvNP3arw1uhUh8=";
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/alloy-rs/solc-builds/raw/260964c1fcae2502c0139070bdc5c83eb7036a68/macosx/aarch64/list.json";
> +      hash = "sha256-xrtb3deMDAuDIjzN1pxm5NyW5NW5OyoOHTFsYyWJCYY=";

seems odd to have 3 different repos to fetch 4 json files... is there a more singular source of truth?
