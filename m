From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alioth: init at 0.5.0
Date: Thu, 05 Sep 2024 12:33:14 +0000
Message-ID: <339782.rc1745404906@nixpkgs.nixlore.dev>
In-Reply-To: <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
References: <339782@nixpkgs.nixlore.dev> <339782.patch.9a37f1e2a327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339782#discussion_r1745404906
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alioth/package.nix b/pkgs/by-name/al/alioth/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "alioth";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
