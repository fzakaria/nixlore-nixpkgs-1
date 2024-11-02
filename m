From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kangaru: init at 4.3.2
Date: Sat, 02 Nov 2024 15:13:48 +0000
Message-ID: <349770.rc1826586132@nixpkgs.nixlore.dev>
In-Reply-To: <349770.patch.7642cf2bdcb5@nixpkgs.nixlore.dev>
References: <349770@nixpkgs.nixlore.dev> <349770.patch.7642cf2bdcb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349770#discussion_r1826586132
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kangaru/package.nix b/pkgs/by-name/ka/kangaru/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Kangaru is an inversion of control container for C++11, C++14 and later.";

```suggestion
    description = "Inversion of control container for C++11, C++14 and later";
```
