From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publicsuffix-list: unstable-2023-02-16 -> 0-unstable-2024-01-07
Date: Sun, 21 Jan 2024 07:30:44 +0000
Message-ID: <282496.rc1460739563@nixpkgs.nixlore.dev>
In-Reply-To: <282496.patch.c943bf8a2ef6@nixpkgs.nixlore.dev>
References: <282496@nixpkgs.nixlore.dev> <282496.patch.c943bf8a2ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282496#discussion_r1460739563
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/publicsuffix-list/default.nix b/pkgs/data/misc/publicsuffix-list/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "publicsuffix-list";
> -  version = "unstable-2023-02-16";
> +  version = "unstable-2024-01-07";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

this has been recently updated 
`
Example: Given a project that has no tags / released versions at all, or applies versionless tags like latest or YYYY-MM-DD-Build, a commit authored on March 15, 2022 would have version = "0-unstable-2022-03-15".`
