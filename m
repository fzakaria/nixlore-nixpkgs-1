From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-autosuggestions-abbreviations-strategy: init at 1.1.1
Date: Tue, 17 Dec 2024 21:48:57 +0000
Message-ID: <365976.rc1889270734@nixpkgs.nixlore.dev>
In-Reply-To: <365976.patch.0c40b33a4a5b@nixpkgs.nixlore.dev>
References: <365976@nixpkgs.nixlore.dev> <365976.patch.0c40b33a4a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365976#discussion_r1889270734
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zsh-autosuggestions-abbreviations-strategy";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "olets";
> +    repo = pname;
> +    rev = "83840e5940c0da14ed1e407026b4f26ede18cbf1"; # TODO, CHANGE REV TO 1.1.1 WHEN TAG IS MADE https://github.com/olets/zsh-autosuggestions-abbreviations-strategy/issues/2

The commit has been tagged.

```suggestion
    tag = "v{finalAttrs.version}";
```
