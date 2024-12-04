From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Wed, 04 Dec 2024 17:27:22 +0000
Message-ID: <338769.rc1869991752@nixpkgs.nixlore.dev>
In-Reply-To: <338769.patch.f286fa79470c@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev> <338769.patch.f286fa79470c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#discussion_r1869991752
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ie/ieda/package.nix b/pkgs/by-name/ie/ieda/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +  src = rootSrc;
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    flex
> +    bison
> +    zlib

```suggestion
    python3
    tcl
```
