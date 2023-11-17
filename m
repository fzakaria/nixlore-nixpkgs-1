From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Fri, 17 Nov 2023 00:48:31 +0000
Message-ID: <267555.rc1396543451@nixpkgs.nixlore.dev>
In-Reply-To: <267555.rc1396381209@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.rc1396381209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1396543451
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,61 @@
> [...]
>      seclists
>      wfuzz
>    ]
> +, writeShellScriptBin
> +, tree
>  }:
> +let
> +  version = "unstable-2023-11-14";

I have removed the version tag, updated the commit message to reflect that, and rebased against master
