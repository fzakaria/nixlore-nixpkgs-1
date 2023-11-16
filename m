From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Thu, 16 Nov 2023 22:04:42 +0000
Message-ID: <267555.rc1396408944@nixpkgs.nixlore.dev>
In-Reply-To: <267555.rc1396381209@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.rc1396381209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1396408944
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

The versioning is a bit weird, since this is a sort of metapackage. Is the current commit message okay?
