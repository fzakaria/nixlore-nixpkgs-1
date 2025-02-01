From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_23: 23.6.1 -> 23.7.0
Date: Sat, 01 Feb 2025 21:17:01 +0000
Message-ID: <378075.rc1938347280@nixpkgs.nixlore.dev>
In-Reply-To: <378075.patch.44a3bf7f22f4@nixpkgs.nixlore.dev>
References: <378075@nixpkgs.nixlore.dev> <378075.patch.44a3bf7f22f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378075#discussion_r1938347280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
> @@ -25,16 +26,12 @@ buildNodejs {
> [...]
> -    })
> -    # test-icu-env is failing on ICU 74.2
> -    # FIXME: remove once https://github.com/nodejs/node/pull/56661 is included in a next release
> -    (fetchpatch2 {
> -      url = "https://github.com/nodejs/node/commit/a364ec1d1cbbd5a6d20ee54d4f8648dd7592ebcd.patch?full_index=1";
> -      hash = "sha256-EL1NgCBzz5O1spwHgocLm5mkORAiqGFst0N6pc3JvFg=";
> +      url =
> +        "https://github.com/nodejs/node/commit/869d0cbca3b0b5e594b3254869a34d549664e089.patch?full_index=1";

```suggestion
      url = "https://github.com/nodejs/node/commit/869d0cbca3b0b5e594b3254869a34d549664e089.patch?full_index=1";
```
