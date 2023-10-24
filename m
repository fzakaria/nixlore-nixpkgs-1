From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Tue, 24 Oct 2023 05:33:39 +0000
Message-ID: <262387.rc1369647651@nixpkgs.nixlore.dev>
In-Reply-To: <262387@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1369647651
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink-tool/default.nix b/pkgs/development/tools/misc/stlink-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +# Add services.udev.packages = [ pkgs.stlink ] to your configuration.nix
> +stdenv.mkDerivation rec {
> +  pname = "stlink-tool";
> +  version = "unstable-2023-10-20";
> +
> +  src = fetchFromGitHub {
> +    owner = "UweBonnes";
> +    repo = pname;

```suggestion
    repo = "stlink-tool";
```
