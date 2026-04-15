From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Wed, 15 Apr 2026 19:57:06 +0000
Message-ID: <424464.rc3089019766@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.57a56c30e09e@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.57a56c30e09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3089019766
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-daily-playlist/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildNavidromePlugin rec {
> +  pname = "listenbrainz-daily-playlist";
> +  version = "5.0.2";
> +
> +  src = pkgs.fetchFromGitHub {
> +    owner = "kgarner7";
> +    repo = "navidrome-listenbrainz-daily-playlist";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
