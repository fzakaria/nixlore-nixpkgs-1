From: "printfn" <printfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 1.4.0 -> 1.4.3
Date: Sun, 25 Feb 2024 05:33:44 +0000
Message-ID: <291056.rc1501747992@nixpkgs.nixlore.dev>
In-Reply-To: <291056.patch.9eef6418f630@nixpkgs.nixlore.dev>
References: <291056@nixpkgs.nixlore.dev> <291056.patch.9eef6418f630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291056#discussion_r1501747992
X-GitHub-Login: printfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fend/default.nix b/pkgs/tools/misc/fend/default.nix
> @@ -16,16 +16,16 @@
> [...]
>    pname = "fend";
> -  version = "1.4.0";
> +  version = "1.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "printfn";
> -    repo = pname;
> +    repo = "printfn";

```suggestion
    repo = "fend";
```
