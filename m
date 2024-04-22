From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 0.38.1 -> 0.39.1
Date: Mon, 22 Apr 2024 13:39:46 +0000
Message-ID: <304725.rc1574777158@nixpkgs.nixlore.dev>
In-Reply-To: <304725.patch.cc046e57bcc8@nixpkgs.nixlore.dev>
References: <304725@nixpkgs.nixlore.dev> <304725.patch.cc046e57bcc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304725#discussion_r1574777158
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/default.nix b/pkgs/applications/window-managers/hyprwm/hyprland/default.nix
> @@ -49,13 +49,12 @@ let
> [...]
> -
> +  version = "0.39.1";
>    src = fetchFromGitHub {
>      owner = "hyprwm";
>      repo = finalAttrs.pname;
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-6y422rx8ScSkjR1dNYGYUxBmFewRYlCz9XZZ+XrVZng=";
> +    hash = "sha256-piBUBQsQ8R20/lX9GMJjwdntal6yfJZMVCIi21XCZ8Y=";

```suggestion
    hash = "sha256-Urb/njWiHYUudXpmK8EKl9Z58esTIG0PxXw5LuM2r5g=";
```
Builds for me with this hash (also the same hash I'm using for my 0.39.1 overlay)
