From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdkaac: 1.0.5 -> 1.0.6
Date: Sun, 19 May 2024 08:57:49 +0000
Message-ID: <312551.rc1605984724@nixpkgs.nixlore.dev>
In-Reply-To: <312551.patch.6656326f03d4@nixpkgs.nixlore.dev>
References: <312551@nixpkgs.nixlore.dev> <312551.patch.6656326f03d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312551#discussion_r1605984724
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/fdkaac/default.nix b/pkgs/applications/audio/fdkaac/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +  version = "1.0.6";
>  
>    src = fetchFromGitHub {
>      owner = "nu774";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-GYvI9T5Bv2OcK0hMAQE7/tE6ajDyqkaak66b3Hc0Fls=";
> +    sha256 = "sha256-nVVeYk7t4+n/BsOKs744stsvgJd+zNnbASk3bAgFTpk=";

```suggestion
    hash = "sha256-nVVeYk7t4+n/BsOKs744stsvgJd+zNnbASk3bAgFTpk=";
```
