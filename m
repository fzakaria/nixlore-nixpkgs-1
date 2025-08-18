From: "LoganBarnett" <LoganBarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dness: init at 0.5.7
Date: Mon, 18 Aug 2025 22:49:30 +0000
Message-ID: <411007.rc2283659763@nixpkgs.nixlore.dev>
In-Reply-To: <411007.rc2262016687@nixpkgs.nixlore.dev>
References: <411007@nixpkgs.nixlore.dev> <411007.rc2262016687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411007#discussion_r2283659763
X-GitHub-Login: LoganBarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  {
> +    pname = name;
> +    inherit src version;
> +    nativeBuildInputs = [
> +      pkg-config
> +    ];
> +    PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +    cargoHash = "sha256-VyjntXsb1FUNguJFEmaZmjeCUHPMHMDICTTMDwExNBI=";

I remember something about this happening too vs. my local setup.  I assumed it was due to a variance in nixpkgs.  I'll switch to this provided value.
