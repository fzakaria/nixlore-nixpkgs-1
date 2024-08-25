From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.open-clip-torch: 2.24.0 -> 2.26.1
Date: Sun, 25 Aug 2024 13:36:55 +0000
Message-ID: <337105.rc1730352110@nixpkgs.nixlore.dev>
In-Reply-To: <337105.patch.fc7ee62b3233@nixpkgs.nixlore.dev>
References: <337105@nixpkgs.nixlore.dev> <337105.patch.fc7ee62b3233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337105#discussion_r1730352110
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/open-clip-torch/default.nix b/pkgs/development/python-modules/open-clip-torch/default.nix
> @@ -1,43 +1,50 @@
> [...]
> -    hash = "sha256-ugbXnXiOY9FrNvr8ZxnAgZO/SLCVoXbRgupi8cUwflU=";
> +    hash = "sha256-XjPOsGet8VNzwEwzz14f1nF3XOgpkb4OERIc6VrDDZ8=";
>    };
>  
> -  nativeBuildInputs = [
> +  build-system = [
> +    pdm-backend
>      setuptools

```suggestion
```
I think we no longer need `setuptools`, either.
