From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootterm: init at 0.5
Date: Sat, 02 Nov 2024 07:47:02 +0000
Message-ID: <352951.rc1826520379@nixpkgs.nixlore.dev>
In-Reply-To: <352951.patch.d90f320eb26d@nixpkgs.nixlore.dev>
References: <352951@nixpkgs.nixlore.dev> <352951.patch.d90f320eb26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352951#discussion_r1826520379
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bootterm/package.nix b/pkgs/by-name/bo/bootterm/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bootterm";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "wtarreau";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "bootterm";
```
