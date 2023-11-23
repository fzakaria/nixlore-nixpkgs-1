From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leaf: init at 0.1.0
Date: Thu, 23 Nov 2023 04:13:41 +0000
Message-ID: <269266.rc1402900540@nixpkgs.nixlore.dev>
In-Reply-To: <269266.patch.25599afd79c8@nixpkgs.nixlore.dev>
References: <269266@nixpkgs.nixlore.dev> <269266.patch.25599afd79c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269266#discussion_r1402900540
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leaf/package.nix b/pkgs/by-name/le/leaf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +
> +  meta = with lib; {
> +    description = "Leaf - a simple system fetch written in rust";

```suggestion
    description = "A simple system fetch written in rust";
```

should not include the package name, as per nixpkgs manual
