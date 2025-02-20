From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopia: 0.18.2 -> 0.19.0
Date: Thu, 20 Feb 2025 15:57:02 +0000
Message-ID: <377435.rc1963851746@nixpkgs.nixlore.dev>
In-Reply-To: <377435.patch.d45fa2611a86@nixpkgs.nixlore.dev>
References: <377435@nixpkgs.nixlore.dev> <377435.patch.d45fa2611a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377435#discussion_r1963851746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopia/package.nix b/pkgs/by-name/ko/kopia/package.nix
> @@ -2,16 +2,16 @@
> [...]
>  buildGoModule rec {
>    pname = "kopia";
> -  version = "0.18.2";
> +  version = "0.19.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;

```suggestion
    owner = "kopia";
    repo = "kopia";
```
