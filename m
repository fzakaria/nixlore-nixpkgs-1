From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urdfdom: 3.3.1 -> 4.0.0
Date: Mon, 05 Feb 2024 15:33:13 +0000
Message-ID: <282671.rc1478443275@nixpkgs.nixlore.dev>
In-Reply-To: <282671.patch.9b398ce9a16c@nixpkgs.nixlore.dev>
References: <282671@nixpkgs.nixlore.dev> <282671.patch.9b398ce9a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282671#discussion_r1478443275
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/urdfdom/default.nix b/pkgs/development/libraries/urdfdom/default.nix
> @@ -1,27 +1,28 @@
> [...]
>    };
>  
>    patches = [
>      # Fix CMake relative install dir assumptions (https://github.com/ros/urdfdom/pull/142)
>      (fetchpatch {
> -      url = "https://github.com/ros/urdfdom/commit/cbe6884d267779463bb444be851f6404e692cc0a.patch";
> -      hash = "sha256-1gTRKIGqiSRion76bGecSfFJSBskYUJguUIa6ePIiX4=";
> +      url = "https://github.com/ros/urdfdom/commit/61a7e35cd5abece97259e76aed8504052b2f5b53.patch";

```suggestion
      url = "https://github.com/ros/urdfdom/pull/142/commits/61a7e35cd5abece97259e76aed8504052b2f5b53.patch";
```
