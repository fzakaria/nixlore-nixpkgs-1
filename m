From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: 22.12 -> 24.07
Date: Tue, 30 Jul 2024 12:56:58 +0000
Message-ID: <330897.rc1696918236@nixpkgs.nixlore.dev>
In-Reply-To: <330897.patch.4597d7fe6e2a@nixpkgs.nixlore.dev>
References: <330897@nixpkgs.nixlore.dev> <330897.patch.4597d7fe6e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330897#discussion_r1696918236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nd/ndn-cxx/package.nix b/pkgs/by-name/nd/ndn-cxx/package.nix
> @@ -1,35 +1,46 @@
> [...]
>    pname = "ndn-cxx";
> -  version = "0.8.1";
> +  version = "0.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "named-data";
>      repo = "ndn-cxx";
>      rev = "${pname}-${version}";

```suggestion
    rev = "ndn-cxx-${version}";
```
