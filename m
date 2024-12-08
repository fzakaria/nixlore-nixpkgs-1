From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nym: 2024.12-aero -> 2024.13-magura-patched
Date: Sun, 08 Dec 2024 14:01:53 +0000
Message-ID: <358978.rc1874830184@nixpkgs.nixlore.dev>
In-Reply-To: <358978.patch.e6a34bc79315@nixpkgs.nixlore.dev>
References: <358978@nixpkgs.nixlore.dev> <358978.patch.e6a34bc79315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358978#discussion_r1874830184
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ny/nym/package.nix b/pkgs/by-name/ny/nym/package.nix
> @@ -13,32 +13,26 @@
> [...]
>    pname = "nym";
> -  version = "2024.12-aero";
> +  version = "2024.13-magura-patched";
>  
>    src = fetchFromGitHub {
>      owner = "nymtech";
>      repo = "nym";
>      rev = "nym-binaries-v${version}";

```suggestion
    tag = "nym-binaries-v${version}";
```
