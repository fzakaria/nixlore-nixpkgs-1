From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karp: init at 0-unstable-2024-11-20
Date: Thu, 28 Nov 2024 21:15:09 +0000
Message-ID: <357773.rc1862691208@nixpkgs.nixlore.dev>
In-Reply-To: <357773.patch.94c04ecddbb4@nixpkgs.nixlore.dev>
References: <357773@nixpkgs.nixlore.dev> <357773.patch.94c04ecddbb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357773#discussion_r1862691208
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "graphics";
> +    repo = "karp";
> +    rev = "f26d6c43adc2feb2b0569df126f3a7be5d95ac2e";
> +    hash = "sha256-w1wrPaqQ6NBtbY5OEtxGlc72mXuLrlefq6A02U9wWHc=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

```suggestion
    cmake
    ninja
```
Use ninja over make may speed up build times a bit
