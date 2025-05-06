From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.acer-wmi-battery: init at 0.1.0-unstable-2025-04-24
Date: Tue, 06 May 2025 16:24:30 +0000
Message-ID: <399159.rc2075842800@nixpkgs.nixlore.dev>
In-Reply-To: <399159.patch.272ca52efa92@nixpkgs.nixlore.dev>
References: <399159@nixpkgs.nixlore.dev> <399159.patch.272ca52efa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399159#discussion_r2075842800
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/acer-wmi-battery/default.nix b/pkgs/os-specific/linux/acer-wmi-battery/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "acer-wmi-battery";
> +  version = "${kernel.version}-${release}";
> +
> +  src = fetchFromGitHub {
> +    owner = "frederik-h";
> +    repo = "acer-wmi-battery";
> +    rev = "v" + release;

```suggestion
    tag = "v${release}";
```
