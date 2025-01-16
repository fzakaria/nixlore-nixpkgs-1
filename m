From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skeditor: 2.8.1 -> 2.8.3; iconConvtools: expand to unix platforms
Date: Thu, 16 Jan 2025 13:15:38 +0000
Message-ID: <365883.rc1918519953@nixpkgs.nixlore.dev>
In-Reply-To: <365883.patch.620de8b78d06@nixpkgs.nixlore.dev>
References: <365883@nixpkgs.nixlore.dev> <365883.patch.620de8b78d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365883#discussion_r1918519953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skeditor/package.nix b/pkgs/by-name/sk/skeditor/package.nix
> @@ -9,13 +9,13 @@
> [...]
>    pname = "skeditor";
> -  version = "2.8.1";
> +  version = "2.8.3";
>  
>    src = fetchFromGitHub {
>      owner = "skeditorteam";
>      repo = "skeditor";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
While we are there ;)
