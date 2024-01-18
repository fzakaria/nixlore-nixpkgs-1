From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fcitx5: 5.1.6 -> 5.1.7
Date: Thu, 18 Jan 2024 10:40:11 +0000
Message-ID: <281749.rc1457254618@nixpkgs.nixlore.dev>
In-Reply-To: <281749.patch.59678658fa5a@nixpkgs.nixlore.dev>
References: <281749@nixpkgs.nixlore.dev> <281749.patch.59678658fa5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281749#discussion_r1457254618
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
> @@ -28,13 +28,13 @@ let
> [...]
> +  version = "1.1.5";
>  
>    src = fetchFromGitHub {
>      owner = "fcitx";
>      repo = "libime";
>      rev = version;
> -    sha256 = "sha256-cjlclemt4xsQcpmZ8CflN79QkOE4m07O4hLOQcLF1nA=";
> +    sha256 = "sha256-0qmxJEdxbO5FLmRWbFzely3+IuBprK3u03Xcm7zA4J4=";

```suggestion
    hash = "sha256-0qmxJEdxbO5FLmRWbFzely3+IuBprK3u03Xcm7zA4J4=";
```
