From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Thu, 17 Oct 2024 09:21:34 +0000
Message-ID: <285660.rc1804418859@nixpkgs.nixlore.dev>
In-Reply-To: <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.patch.c3c09a31e6fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1804418859
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +, autoPatchelfHook
> +
> +, libusb1
> +, qt5
> +, libGL
> +}:
> +stdenv.mkDerivation {
> +  pname = "xppen";

See https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-2411961311 for explanation

```suggestion
  pname = "xppen_3";
```
