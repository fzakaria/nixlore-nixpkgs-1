From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: trunk-recorder at 4.7.1
Date: Thu, 24 Oct 2024 07:14:12 +0000
Message-ID: <319157.rc1814400698@nixpkgs.nixlore.dev>
In-Reply-To: <319157.patch.2bb41346a899@nixpkgs.nixlore.dev>
References: <319157@nixpkgs.nixlore.dev> <319157.patch.2bb41346a899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319157#discussion_r1814400698
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trunk-recorder/package.nix b/pkgs/by-name/tr/trunk-recorder/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +, spdlog
> +, volk
> +, sox
> +, fdk-aac-encoder
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "trunk-recorder";
> +  version = "4.7.1";

```suggestion
  version = "5.0.1";
```
