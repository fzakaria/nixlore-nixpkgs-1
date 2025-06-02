From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 02 Jun 2025 10:34:01 +0000
Message-ID: <361571.rc2120727256@nixpkgs.nixlore.dev>
In-Reply-To: <361571.patch.725597318e65@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.patch.725597318e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2120727256
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pihole-web/package.nix b/pkgs/by-name/pi/pihole-web/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "pihole-web";
> +  version = "6.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "web";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
