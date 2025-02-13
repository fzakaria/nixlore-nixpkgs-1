From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Snort: init at 3.6.3.0
Date: Thu, 13 Feb 2025 10:18:26 +0000
Message-ID: <381363.rc1954222427@nixpkgs.nixlore.dev>
In-Reply-To: <381363.patch.e889770f0081@nixpkgs.nixlore.dev>
References: <381363@nixpkgs.nixlore.dev> <381363.patch.e889770f0081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381363#discussion_r1954222427
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdaq/package.nix b/pkgs/by-name/li/libdaq/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "libdaq";
> +  version = "3.0.18";
> +
> +  src = fetchFromGitHub {
> +    owner = "snort3";
> +    repo = "libdaq";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
