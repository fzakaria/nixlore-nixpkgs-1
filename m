From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carapace: 1.0.5 -> 1.0.6
Date: Fri, 13 Sep 2024 01:43:05 +0000
Message-ID: <341304.rc1758035770@nixpkgs.nixlore.dev>
In-Reply-To: <341304.patch.2ec6fe1a72ee@nixpkgs.nixlore.dev>
References: <341304@nixpkgs.nixlore.dev> <341304.patch.2ec6fe1a72ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341304#discussion_r1758035770
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/carapace/default.nix b/pkgs/shells/carapace/default.nix
> @@ -2,16 +2,16 @@
> [...]
>  buildGoModule rec {
>    pname = "carapace";
> -  version = "1.0.5";
> +  version = "1.0.6";
>  
>    src = fetchFromGitHub {
> -    owner = "rsteube";
> +    owner = "${pname}-sh";

```suggestion
    owner = "carapace-sh";
```

we consider using pname an anti-pattern
