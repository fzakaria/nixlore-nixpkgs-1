From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.65.2 -> 1.66.0
Date: Sun, 10 Mar 2024 18:21:47 +0000
Message-ID: <294749.rc1518924610@nixpkgs.nixlore.dev>
In-Reply-To: <294749.patch.23299b9ec4e4@nixpkgs.nixlore.dev>
References: <294749@nixpkgs.nixlore.dev> <294749.patch.23299b9ec4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294749#discussion_r1518924610
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -6,16 +6,16 @@
> [...]
>  buildGoModule rec {
>    pname = "rclone";
> -  version = "1.65.2";
> +  version = "1.66.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "rclone";
    repo = "rclone";
```
