From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.54.0 -> 0.65.2
Date: Thu, 22 Feb 2024 19:24:29 +0000
Message-ID: <287998.rc1499802912@nixpkgs.nixlore.dev>
In-Reply-To: <287998.patch.bb17549839f5@nixpkgs.nixlore.dev>
References: <287998@nixpkgs.nixlore.dev> <287998.patch.bb17549839f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287998#discussion_r1499802912
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
> @@ -2,26 +2,29 @@
> [...]
>  buildGoModule rec {
>    pname = "dnsproxy";
> -  version = "0.54.0";
> +  version = "0.64.1";
>  
>    src = fetchFromGitHub {
>      owner = "AdguardTeam";
>      repo = pname;

```suggestion
    repo = "dnsproxy";
```
