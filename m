From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-weather: init at 0.0.3
Date: Sun, 08 Sep 2024 19:44:10 +0000
Message-ID: <340518.rc1749338787@nixpkgs.nixlore.dev>
In-Reply-To: <340518.patch.227afc48a213@nixpkgs.nixlore.dev>
References: <340518@nixpkgs.nixlore.dev> <340518.patch.227afc48a213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340518#discussion_r1749338787
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-weather/package.nix b/pkgs/by-name/ni/nix-weather/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  buildInputs =
> +    [
> +      openssl
> +      installShellFiles
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      libiconv
> +      darwin.apple_sdk.frameworks.Security

```suggestion
      darwin.apple_sdk.frameworks.Security
      darwin.apple_sdk.frameworks.SystemConfiguration
```
