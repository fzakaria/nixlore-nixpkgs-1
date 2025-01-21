From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Tue, 21 Jan 2025 15:03:06 +0000
Message-ID: <357608.rc1923889453@nixpkgs.nixlore.dev>
In-Reply-To: <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.patch.1d049a42f1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1923889453
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/ipbus-uhal/package.nix b/pkgs/by-name/ip/ipbus-uhal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "uhal";
> +  version = "2.8.16";
> +  src = fetchFromGitHub {
> +    owner = "ipbus";
> +    repo = "ipbus-software";
> +    hash = "sha256-R+a9VmONyWh3BEYoMjRcXKv+3HaNcKbJDnYH1hXHdPg=";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
New shorthand
