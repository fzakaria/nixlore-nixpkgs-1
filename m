From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Wed, 22 Jan 2025 17:21:14 +0000
Message-ID: <373289.rc1925696003@nixpkgs.nixlore.dev>
In-Reply-To: <373289.patch.58caa683ded9@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev> <373289.patch.58caa683ded9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#discussion_r1925696003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bold/package.nix b/pkgs/by-name/bo/bold/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bold";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "kubkon";
> +    repo = "bold";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
