From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cirrus-cli: 0.120.1 -> 0.120.2
Date: Thu, 04 Jul 2024 13:34:41 +0000
Message-ID: <324483.rc1665722807@nixpkgs.nixlore.dev>
In-Reply-To: <324483.patch.e5fdf7fbf684@nixpkgs.nixlore.dev>
References: <324483@nixpkgs.nixlore.dev> <324483.patch.e5fdf7fbf684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324483#discussion_r1665722807
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/cirrus-cli/default.nix b/pkgs/development/tools/continuous-integration/cirrus-cli/default.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "0.120.2";
>  
>    src = fetchFromGitHub {
>      owner = "cirruslabs";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-QHLg35Cv18DQleIcXTOGteesSWJ5jK4TayD3OLLrrAY=";
> +    sha256 = "sha256-IVhO8F5KhwCDJ4cm/Iu9vSuAKAF3l1vIjIqSzfYn9Ck=";

```suggestion
    hash = "sha256-IVhO8F5KhwCDJ4cm/Iu9vSuAKAF3l1vIjIqSzfYn9Ck=";
```
