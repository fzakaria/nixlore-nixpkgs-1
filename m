From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fugashi: 1.3.0 -> 1.5.1
Date: Sat, 23 Aug 2025 01:22:00 +0000
Message-ID: <419894.rc2295000924@nixpkgs.nixlore.dev>
In-Reply-To: <419894.patch.4cf147eb1045@nixpkgs.nixlore.dev>
References: <419894@nixpkgs.nixlore.dev> <419894.patch.4cf147eb1045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419894#discussion_r2295000924
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -14,19 +14,19 @@
> [...]
>      owner = "polm";
>      repo = "fugashi";
>      tag = "v${version}";
> -    hash = "sha256-4i7Q+TtXTQNSJ1EIcS8KHrVPdCJAgZh86Y6lB8772XU=";
> +    hash = "sha256-rkQskRz7lgVBrqBeyj9kWO2/7POrZ0TaM+Z7mhpZLvM=";
>    };
>  
>    nativeBuildInputs = [

```suggestion
  build-system = [
```
