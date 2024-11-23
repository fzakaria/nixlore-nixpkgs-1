From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aw-watcher-window-wayland: 6108ad3df8e157965a43566fa35cdaf144b1c51b -> unstable-2024-10-08; switch to fetchCargoVendor
Date: Sat, 23 Nov 2024 11:34:32 +0000
Message-ID: <358396.rc1855177243@nixpkgs.nixlore.dev>
In-Reply-To: <358396.patch.46c222a1211d@nixpkgs.nixlore.dev>
References: <358396@nixpkgs.nixlore.dev> <358396.patch.46c222a1211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358396#discussion_r1855177243
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix b/pkgs/by-name/aw/aw-watcher-window-wayland/package.nix
> @@ -4,36 +4,47 @@
> [...]
> +  darwin,
> +  wayland,
> +  unstableGitUpdater,
>  }:
>  rustPlatform.buildRustPackage rec {
>    pname = "aw-watcher-window-wayland";
> -  version = "6108ad3df8e157965a43566fa35cdaf144b1c51b";
> +  version = "unstable-2024-10-08";

```suggestion
  version = "0-unstable-2024-10-08";
```
The `version` attribute must always start with a digit. See the [versioning conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning) in the `pkgs/` README.
