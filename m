From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: 2018-03-15 -> 2023-11-15
Date: Thu, 16 Nov 2023 20:59:32 +0000
Message-ID: <267652.rc1396328965@nixpkgs.nixlore.dev>
In-Reply-To: <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
References: <267652@nixpkgs.nixlore.dev> <267652.patch.7333ef5b8f73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267652#discussion_r1396328965
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/edid-generator/default.nix b/pkgs/tools/misc/edid-generator/default.nix
> @@ -1,47 +1,75 @@
> [...]
> -    sha256 = "0j6wqzx5frca8b5i6812vvr5iwk7440fka70bmqn00k0vfhsc2x3";
> +    rev = "9430c121e0b31d8d60799379f73722f08f2e62a1";
> +    sha256 = "sha256-CoEcAl5680fCOF2XxxGSiBs6AqdsbBbaM+ENAC2lOU8=";
>    };
> +  patches = [
> +    (fetchpatch {
> +      # https://github.com/akatrevorjay/edid-generator/pull/29
> +      url = "https://github.com/nazarewk/edid-generator/compare/9430c121e0b31d8d60799379f73722f08f2e62a1...cc9572bb94cdde0ff6e930bfd9354a3c8badc168.patch";

```suggestion
      url = "https://github.com/akatrevorjay/edid-generator/pull/29/commits/cc9572bb94cdde0ff6e930bfd9354a3c8badc168.patch";
```
