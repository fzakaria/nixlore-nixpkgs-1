From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpt4all: 3.4.2 -> 3.9.0
Date: Thu, 06 Feb 2025 08:16:40 +0000
Message-ID: <372723.rc1944285763@nixpkgs.nixlore.dev>
In-Reply-To: <372723.patch.22d656db36ab@nixpkgs.nixlore.dev>
References: <372723@nixpkgs.nixlore.dev> <372723.patch.22d656db36ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372723#discussion_r1944285763
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/optional-lite/package.nix b/pkgs/by-name/op/optional-lite/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = ''A C++17-like optional, a nullable object for C++98, C++11 and later in a single-file header-only library '';
> +    homepage = "https://github.com/martinmoene/optional-lite";
> +    changelog = "https://github.com/martinmoene/optional-lite/blob/${src.rev}/CHANGES.txt";

```suggestion
    changelog = "https://github.com/martinmoene/optional-lite/blob/v${version}/CHANGES.txt";
```
