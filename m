From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 10:12:45 +0000
Message-ID: <373563.rc1914566893@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.5950ae0f2d7b@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.5950ae0f2d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914566893
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-keyfile/default.nix b/pkgs/development/python-modules/eth-keyfile/default.nix
> @@ -12,21 +12,19 @@
> [...]
> -  pyproject = true;
> -  disabled = pythonOlder "3.8";
> +  version = "0.8.1";
>  
>    src = fetchFromGitHub {
>      owner = "ethereum";
>      repo = "eth-keyfile";
>      rev = "v${version}";

```suggestion
    tag = "v${version}";
```
