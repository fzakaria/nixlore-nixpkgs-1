From: "csutora" <csutora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsproxy: 0.54.0 -> 0.65.0
Date: Thu, 22 Feb 2024 18:53:31 +0000
Message-ID: <288686.rc1499747854@nixpkgs.nixlore.dev>
In-Reply-To: <288686.rc1499729017@nixpkgs.nixlore.dev>
References: <288686@nixpkgs.nixlore.dev> <288686.rc1499729017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288686#discussion_r1499747854
X-GitHub-Login: csutora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsproxy/default.nix b/pkgs/tools/networking/dnsproxy/default.nix
> @@ -2,13 +2,13 @@
> [...]
>    pname = "dnsproxy";
> -  version = "0.54.0";
> +  version = "0.65.0";
>  
>    src = fetchFromGitHub {
>      owner = "AdguardTeam";
> -    repo = pname;
> +    repo = "dnsproxy";

@dotlambda suggested the edit, I thought I was making a mistake.
