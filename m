From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptscript: 0.5.0 -> 0.8.2
Date: Wed, 19 Jun 2024 01:09:24 +0000
Message-ID: <320386.rc1645265983@nixpkgs.nixlore.dev>
In-Reply-To: <320386.rc1645258597@nixpkgs.nixlore.dev>
References: <320386@nixpkgs.nixlore.dev> <320386.rc1645258597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320386#discussion_r1645265983
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gptscript/package.nix b/pkgs/by-name/gp/gptscript/package.nix
> @@ -2,19 +2,24 @@
>    lib,
>    buildGo122Module,
>    fetchFromGitHub,
> +  pkgs,

Thanks! Just fixed it
