From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.22.1 -> 1.23.1
Date: Mon, 17 Feb 2025 22:34:51 +0000
Message-ID: <380879.rc1958826639@nixpkgs.nixlore.dev>
In-Reply-To: <380879.patch.3196edb3c7ef@nixpkgs.nixlore.dev>
References: <380879@nixpkgs.nixlore.dev> <380879.patch.3196edb3c7ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380879#discussion_r1958826639
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
> @@ -12,13 +12,13 @@
> [...]
>    pname = "openfortivpn";
> -  version = "1.22.1";
> +  version = "1.23.1";
>  
>    src = fetchFromGitHub {
>      owner = "adrienverge";
>      repo = pname;
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
