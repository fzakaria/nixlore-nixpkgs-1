From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: init
Date: Wed, 22 May 2024 19:27:58 +0000
Message-ID: <313745.rc1610539238@nixpkgs.nixlore.dev>
In-Reply-To: <313745.patch.80a2b84def48@nixpkgs.nixlore.dev>
References: <313745@nixpkgs.nixlore.dev> <313745.patch.80a2b84def48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313745#discussion_r1610539238
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pappl2/package.nix b/pkgs/by-name/pa/pappl2/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +, enablePng ? true
> +, enableUsb ? true
> +, enablePam ? true
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pappl2";
> +  version = "unstable-2024-05-22";

```suggestion
  version = "0-unstable-2024-05-22";
```
