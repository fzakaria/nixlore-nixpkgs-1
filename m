From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mingtest: init at 0.1.9
Date: Thu, 22 Aug 2024 19:16:00 +0000
Message-ID: <327902.rc1727684012@nixpkgs.nixlore.dev>
In-Reply-To: <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
References: <327902@nixpkgs.nixlore.dev> <327902.patch.33bcb49957ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327902#discussion_r1727684012
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mingtest/package.nix b/pkgs/by-name/mi/mingtest/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  buildInputs = [
> +    cmake
> +  ];
> +
> +  meta = {
> +    description = "A minimalistic C++ unit test framework";

```suggestion
    description = "Minimalistic C++ unit test framework";
```
