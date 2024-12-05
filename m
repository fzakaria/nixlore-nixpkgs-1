From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morewaita-icon-theme: 47.1-> 47.2
Date: Thu, 05 Dec 2024 03:03:18 +0000
Message-ID: <361807.rc1870553029@nixpkgs.nixlore.dev>
In-Reply-To: <361807.patch.fa65627351f6@nixpkgs.nixlore.dev>
References: <361807@nixpkgs.nixlore.dev> <361807.patch.fa65627351f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361807#discussion_r1870553029
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
> @@ -7,13 +7,13 @@
> [...]
>    pname = "morewaita-icon-theme";
> -  version = "47.1";
> +  version = "47.2";
>  
>    src = fetchFromGitHub {
>      owner = "somepaulo";
>      repo = "MoreWaita";
>      rev = "${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
Seems that upstream has started prefixing their tags with `v`, so we need to reflect that here in order to get the right URL
