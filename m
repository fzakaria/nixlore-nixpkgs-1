From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: 330 -> 331
Date: Sun, 29 Dec 2024 20:24:19 +0000
Message-ID: <368886.rc1899188310@nixpkgs.nixlore.dev>
In-Reply-To: <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
References: <368886@nixpkgs.nixlore.dev> <368886.patch.af9751f3fcdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368886#discussion_r1899188310
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -39,13 +39,13 @@
> [...]
>    pname = "cockpit";
> -  version = "330";
> +  version = "331";
>  
>    src = fetchFromGitHub {
>      owner = "cockpit-project";
>      repo = "cockpit";
>      rev = "refs/tags/${version}";

```suggestion
    tag = finalAttrs.version;
```
