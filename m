From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: fix hash of monit-5.35.0
Date: Wed, 23 Apr 2025 11:05:15 +0000
Message-ID: <401100.rc2055810381@nixpkgs.nixlore.dev>
In-Reply-To: <401100.patch.31f64ab02d5a@nixpkgs.nixlore.dev>
References: <401100@nixpkgs.nixlore.dev> <401100.patch.31f64ab02d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401100#discussion_r2055810381
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monit/package.nix b/pkgs/by-name/mo/monit/package.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://mmonit.com/monit/dist/monit-${version}.tar.gz";
> -    sha256 = "sha256-l2DDqihhH8FDhmZUCs4A1XKk8pdCo6VG1lYodEr19HQ=";
> +    sha256 = "sha256-6VIqeLlU6u6TPEgQ23uZo2+UHgIsorAVcBhdTOQdjxI=";

```suggestion
    hash = "sha256-6VIqeLlU6u6TPEgQ23uZo2+UHgIsorAVcBhdTOQdjxI=";
```
