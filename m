From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: init at 1.0.3
Date: Tue, 21 May 2024 14:02:37 +0000
Message-ID: <308567.rc1608394247@nixpkgs.nixlore.dev>
In-Reply-To: <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
References: <308567@nixpkgs.nixlore.dev> <308567.patch.8d285d87723d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308567#discussion_r1608394247
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dummyhttp/package.nix b/pkgs/by-name/du/dummyhttp/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = with lib; {
> +    description = "Super simple HTTP server that replies a fixed body with a fixed response code";
> +    homepage = "https://github.com/svenstaro/dummyhttp";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
