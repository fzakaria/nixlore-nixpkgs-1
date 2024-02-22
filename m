From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.54.0 -> 0.65.2
Date: Thu, 22 Feb 2024 19:24:39 +0000
Message-ID: <287998.rc1499803212@nixpkgs.nixlore.dev>
In-Reply-To: <287998.patch.bb17549839f5@nixpkgs.nixlore.dev>
References: <287998@nixpkgs.nixlore.dev> <287998.patch.bb17549839f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287998#discussion_r1499803212
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
> @@ -2,26 +2,29 @@
> [...]
> +  version = "0.64.1";
>  
>    src = fetchFromGitHub {
>      owner = "AdguardTeam";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-wA88v8zF5sq3NQwKh8g4k/COviuaegGn6bBTzBMcdGM=";
> +    sha256 = "sha256-w5eGMf6noQh8K2TlHmT7Qj/pU96J3Y1qrn4inrQ2FL4=";

```suggestion
    hash = "sha256-w5eGMf6noQh8K2TlHmT7Qj/pU96J3Y1qrn4inrQ2FL4=";
```
