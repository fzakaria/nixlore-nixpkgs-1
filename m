From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dockerTools.streamLayeredImage: add includeNixDB argument, expose conf and streamScript
Date: Sun, 05 May 2024 20:12:44 +0000
Message-ID: <308822.rc1590402192@nixpkgs.nixlore.dev>
In-Reply-To: <308822.patch.62e9e0f963af@nixpkgs.nixlore.dev>
References: <308822@nixpkgs.nixlore.dev> <308822.patch.62e9e0f963af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308822#discussion_r1590402192
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -911,6 +911,8 @@ rec {
>      , fakeRootCommands ? ""
>      , enableFakechroot ? false
>      , includeStorePaths ? true
> +      # Generate a Nix DB inside the image. The same caveats as `buildImageWithNixDb` apply.

```suggestion
```

Please move this to user documentation at `doc/build-helpers/images/dockertools.section.md`.
