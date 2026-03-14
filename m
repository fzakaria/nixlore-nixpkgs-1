From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openleadr-rs: init at 0.1.3
Date: Sat, 14 Mar 2026 00:34:11 +0000
Message-ID: <351771.rc2934347574@nixpkgs.nixlore.dev>
In-Reply-To: <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
References: <351771@nixpkgs.nixlore.dev> <351771.patch.079c7de13847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351771#discussion_r2934347574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openleadr-rs/package.nix b/pkgs/by-name/op/openleadr-rs/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "openleadr-rs";
> +  version = "v0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "OpenLEADR";
> +    repo = "openleadr-rs";
> +    rev = version;

```suggestion
    tag = "v${version}";
```
