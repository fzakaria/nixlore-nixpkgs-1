From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esdm: 1.1.0 -> 1.1.1
Date: Sat, 27 Jul 2024 11:06:21 +0000
Message-ID: <330382.rc1693940727@nixpkgs.nixlore.dev>
In-Reply-To: <330382.patch.cba85d7d9990@nixpkgs.nixlore.dev>
References: <330382@nixpkgs.nixlore.dev> <330382.patch.cba85d7d9990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330382#discussion_r1693940727
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/esdm/default.nix b/pkgs/os-specific/linux/esdm/default.nix
> @@ -59,13 +59,13 @@ assert cryptoBackend == "openssl" || cryptoBackend == "botan" || cryptoBackend =
> [...]
> +  version = "1.1.1";
>  
>    src = fetchFromGitHub {
>      owner = "smuellerDD";
>      repo = "esdm";
>      rev = "v${version}";
> -    sha256 = "sha256-UH6ws/hfHdcmbLETyZ0b4wDm8nHPdLsot3ZhIljpUlw=";
> +    sha256 = "sha256-Z8cIjNI+Qi6O2e72vbEefbCCXyIA+lcEMDzWJReGrUs=";

```suggestion
    hash = "sha256-Z8cIjNI+Qi6O2e72vbEefbCCXyIA+lcEMDzWJReGrUs=";
```
