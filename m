From: "soispha" <soispha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manim-slides: init at 5.1.3
Date: Sat, 23 Mar 2024 09:43:59 +0000
Message-ID: <298198.rc1536604766@nixpkgs.nixlore.dev>
In-Reply-To: <298198.patch.4a29c8ab03f3@nixpkgs.nixlore.dev>
References: <298198@nixpkgs.nixlore.dev> <298198.patch.4a29c8ab03f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298198#discussion_r1536604766
X-GitHub-Login: soispha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -64,8 +64,10 @@ in python.pkgs.buildPythonApplication rec {
>  
>    pythonRelaxDeps = [

The version locks on these dependencies seem to [already](https://github.com/ManimCommunity/manim/commit/61a2d05b69862a49692bef01e776ff305beadf39)  have been relaxed on the upstream branch ([watchdog](https://github.com/ManimCommunity/manim/blob/main/pyproject.toml#L57) and [isosurfaces](https://github.com/ManimCommunity/manim/blob/main/pyproject.toml#L36)). We should probably have a comment here, noting to change that, when a new release is made.
