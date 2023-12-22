From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallust: 2.7.1 -> 2.8.0
Date: Fri, 22 Dec 2023 07:27:03 +0000
Message-ID: <275959.rc1434795761@nixpkgs.nixlore.dev>
In-Reply-To: <275959.patch.3102095f5747@nixpkgs.nixlore.dev>
References: <275959@nixpkgs.nixlore.dev> <275959.patch.3102095f5747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275959#discussion_r1434795761
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wallust/default.nix b/pkgs/applications/misc/wallust/default.nix
> @@ -15,10 +15,14 @@ rustPlatform.buildRustPackage {
> [...]
>      repo = "wallust";
>      rev = version;
> -    hash = "sha256-WhL2HWM1onRrCqWJPLnAVMd/f/xfLrK3mU8jFSLFjAM=";
> +    hash = "sha256-qX+pU/ovRV7dA35qSA724vV9azz7dMbEyMVBzqS47Ps=";
>    };
>  
> -  cargoSha256 = "sha256-pR2vdqMGJZ6zvXwwKUIPjb/lWzVgYqQ7C7/sk/+usc4=";
> +  cargoSha256 = "sha256-PAO7qxaKrRKYoC5RElNCylqRzOgvzPyxb6tTzW4jNi4=";

```suggestion
  cargoHash = "sha256-PAO7qxaKrRKYoC5RElNCylqRzOgvzPyxb6tTzW4jNi4=";
```
