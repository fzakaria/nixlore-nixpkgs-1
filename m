From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chess-tui: init at 1.2.0
Date: Wed, 10 Apr 2024 12:06:59 +0000
Message-ID: <299048.rc1559321917@nixpkgs.nixlore.dev>
In-Reply-To: <299048.patch.f5933f5148ff@nixpkgs.nixlore.dev>
References: <299048@nixpkgs.nixlore.dev> <299048.patch.f5933f5148ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299048#discussion_r1559321917
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +
> +  pname = "chess-tui";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "thomas-mauran";
> +    repo = "${pname}";

```suggestion
    repo = "chess-tui";
```
