From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ws-protocol: init at 1.4.0
Date: Mon, 31 Mar 2025 02:59:47 +0000
Message-ID: <393027.rc2020361109@nixpkgs.nixlore.dev>
In-Reply-To: <393027.patch.e197d380de40@nixpkgs.nixlore.dev>
References: <393027@nixpkgs.nixlore.dev> <393027.patch.e197d380de40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393027#discussion_r2020361109
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "ws-protocol";
> +  version = "1.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "foxglove";
> +    repo = "ws-protocol";
> +    tag = "releases/cpp/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
not necessary anymore.
