From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 17:17:51 +0000
Message-ID: <307880.rc1676862481@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.cdf968c68d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676862481
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtapi/package.nix b/pkgs/by-name/li/libtapi/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +  cmakeDir = "../llvm";
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "LLVM_ENABLE_PROJECTS" "clang;tapi")
> +    (lib.cmakeFeature "LLVM_EXTERNAL_PROJECTS" "tapi")
> +    (lib.cmakeBool "TAPI_INCLUDE_DOCS" true)
> +    # Matches the verson string format reported by upstream `tapi`.

```suggestion
    # Matches the version string format reported by upstream `tapi`.
```
