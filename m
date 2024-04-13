From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anilibria-winmaclinux: 1.2.15 -> 1.2.16.1
Date: Sat, 13 Apr 2024 06:13:14 +0000
Message-ID: <303775.rc1563747001@nixpkgs.nixlore.dev>
In-Reply-To: <303775.patch.96eb78b80ccb@nixpkgs.nixlore.dev>
References: <303775@nixpkgs.nixlore.dev> <303775.patch.96eb78b80ccb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303775#discussion_r1563747001
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anilibria-winmaclinux/default.nix b/pkgs/applications/video/anilibria-winmaclinux/default.nix
> @@ -11,23 +11,27 @@
> [...]
> +  version = "1.2.16.1";
>  
>    src = fetchFromGitHub {
>      owner = "anilibria";
>      repo = "anilibria-winmaclinux";
>      rev = version;
> -    sha256 = "sha256-pfM3o4H3XJ4ZE0FXVR1k8pc7lr7SOQjKEMWuG9YkvvI=";
> +    sha256 = "sha256-QQliz/tLeYsWgh/ZAO7FfbApAEqWhWoaQe9030QZxA8=";

```suggestion
    hash = "sha256-QQliz/tLeYsWgh/ZAO7FfbApAEqWhWoaQe9030QZxA8=";
```

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub

> hash is currently preferred.
