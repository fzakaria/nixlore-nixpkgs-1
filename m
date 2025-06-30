From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Mon, 30 Jun 2025 20:33:08 +0000
Message-ID: <421200.rc2175848618@nixpkgs.nixlore.dev>
In-Reply-To: <421200.r2972572763@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.r2972572763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2175848618
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/jib-cli/default.nix b/pkgs/build-support/jib-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "jib-cli";
> +  version = "0.13.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/GoogleContainerTools/jib/releases/download/v${version}-cli/jib-jre-${version}.zip";
> +    sha256 = "0q843vrbxlzhb22s8yayc3jm6i9cg4afxf16fa0x7ri1c9va9xp8";

```suggestion
    hash = "sha256-6PakdmIh5tOBcia47hR5LEVT5WBeeaSFWPDTvvIeBGE=";
```
