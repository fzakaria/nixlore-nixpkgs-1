From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 10 Nov 2023 01:22:25 +0000
Message-ID: <265771.rc1388763940@nixpkgs.nixlore.dev>
In-Reply-To: <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.patch.2f51cb1f8f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1388763940
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,176 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/SpikeHD/Dorion/releases/download/v${finalAttrs.version }/Dorion_${finalAttrs.version}_amd64.deb";
> -    hash = "sha256-FghJM34GMt8+4b6jsQQSsfmHIyua/pjRHKNErGyK/kw=";
> +  src = fetchFromGitHub {
> +    owner = "SpikeHD";
> +    repo = pname;
> +    rev = "08f784baa85bbdc2a0125a6133d85827a8d891dc";
> +    sha256 = "sha256-6lYnRW1vHmwuNEr2NNgyPtq/m4dQNmBVBquje528IGI=";

```suggestion
    hash = "sha256-6lYnRW1vHmwuNEr2NNgyPtq/m4dQNmBVBquje528IGI=";
```
