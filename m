From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoof-dpi: init at 0.10.4
Date: Sat, 03 Aug 2024 12:54:27 +0000
Message-ID: <331972.rc1702753516@nixpkgs.nixlore.dev>
In-Reply-To: <331972.patch.b0dddd994ce5@nixpkgs.nixlore.dev>
References: <331972@nixpkgs.nixlore.dev> <331972.patch.b0dddd994ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331972#discussion_r1702753516
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spoof-dpi/package.nix b/pkgs/by-name/sp/spoof-dpi/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildGoModule rec {
> +  pname = "spoof-dpi";
> +  version = "0.10.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "xvzc";
> +    repo = "SpoofDPI";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
