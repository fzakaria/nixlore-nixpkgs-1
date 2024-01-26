From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ff2mpv: 4.0.0 -> 5.0.1
Date: Fri, 26 Jan 2024 11:22:33 +0000
Message-ID: <283974.rc1467542710@nixpkgs.nixlore.dev>
In-Reply-To: <283974.patch.4fba3950e2d4@nixpkgs.nixlore.dev>
References: <283974@nixpkgs.nixlore.dev> <283974.patch.4fba3950e2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283974#discussion_r1467542710
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ff2mpv/default.nix b/pkgs/applications/misc/ff2mpv/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "5.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "woodruffw";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-sxUp/JlmnYW2sPDpIO2/q40cVJBVDveJvbQMT70yjP4=";
> +    sha256 = "sha256-unSnySEhaaLIW/6R+vmNONb5xMSgQLtSsOLGcfuW0RY=";

```suggestion
    hash = "sha256-unSnySEhaaLIW/6R+vmNONb5xMSgQLtSsOLGcfuW0RY=";
```
