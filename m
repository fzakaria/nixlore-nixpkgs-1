From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rain-bittorrent: init at 1.12.17
Date: Wed, 23 Oct 2024 19:58:58 +0000
Message-ID: <335455.rc1813452216@nixpkgs.nixlore.dev>
In-Reply-To: <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev> <335455.patch.28b62e18cd63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455#discussion_r1813452216
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule {
> +  pname = "rain";
> +  version = "1.12.17";

```suggestion
  version = "1.13.0";
```
New version has been released by now.
