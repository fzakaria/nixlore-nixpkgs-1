From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authoscope: refactor
Date: Mon, 06 Jan 2025 15:13:43 +0000
Message-ID: <371250.rc1904275317@nixpkgs.nixlore.dev>
In-Reply-To: <371250.patch.5fd77b8b0619@nixpkgs.nixlore.dev>
References: <371250@nixpkgs.nixlore.dev> <371250.patch.5fd77b8b0619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371250#discussion_r1904275317
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/authoscope/default.nix b/pkgs/tools/security/authoscope/default.nix
> @@ -17,9 +17,9 @@ rustPlatform.buildRustPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "kpcyrd";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-SKgb/N249s0+Rb59moBT/MeFb4zAAElCMQJto0diyUk=";
> +    repo = "authoscope";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
