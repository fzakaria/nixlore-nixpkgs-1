From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Tue, 24 Dec 2024 05:57:42 +0000
Message-ID: <367781.rc1896426798@nixpkgs.nixlore.dev>
In-Reply-To: <367781.patch.0cf542bc41fa@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev> <367781.patch.0cf542bc41fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#discussion_r1896426798
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerstation/package.nix b/pkgs/by-name/po/powerstation/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "powerstation";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ShadowBlip";
> +    repo = "PowerStation";
> +    rev = "refs/tags/v${version}";

```suggestion
    tag = "v${version}";
```
Is the new recommendation
