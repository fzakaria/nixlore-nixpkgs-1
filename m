From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk 1.3.1 -> 1.3.8
Date: Tue, 04 Mar 2025 20:40:18 +0000
Message-ID: <387034.rc1980196973@nixpkgs.nixlore.dev>
In-Reply-To: <387034.rc1979924125@nixpkgs.nixlore.dev>
References: <387034@nixpkgs.nixlore.dev> <387034.rc1979924125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387034#discussion_r1980196973
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
> @@ -35,42 +35,46 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "rustdesk";
>      repo = "rustdesk";
> -    rev = version;
> -    hash = "sha256-PioaSdvgJ9oXC5DAbl+em7rxcGx1om9+sjCMdrvox90=";
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-m1bFljZL8vNaugepVs8u1EWNpDLtxgSSZqKGQmgrmsA=";
> +    fetchSubmodules = true;

Hi,

Can you explain me why this change ?

Best Regards
