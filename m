From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplumber: init at 0.39.2
Date: Sun, 29 Sep 2024 04:41:26 +0000
Message-ID: <344346.rc1779906346@nixpkgs.nixlore.dev>
In-Reply-To: <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
References: <344346@nixpkgs.nixlore.dev> <344346.patch.11d10df01add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344346#discussion_r1779906346
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "inputplumber";
> +  version = "0.35.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "ShadowBlip";
> +    repo = "InputPlumber";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
