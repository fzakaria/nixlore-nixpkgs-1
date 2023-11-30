From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ktx-tools: init at 4.3.2
Date: Thu, 30 Nov 2023 20:28:10 +0000
Message-ID: <267009.rc1411225316@nixpkgs.nixlore.dev>
In-Reply-To: <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
References: <267009@nixpkgs.nixlore.dev> <267009.patch.4ed0ebac06b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267009#discussion_r1411225316
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kt/ktx-tools/package.nix b/pkgs/by-name/kt/ktx-tools/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    ninja
> +    pkg-config
> +  ];
> +
> +  cmakeBuildType = "RelWithDebInfo";
> +
> +  cmakeFlags = [
> +    "-DKTX_FEATURE_DOC=ON"

```suggestion
    (lib.cmakeBool  "KTX_FEATURE_DOC" true)
```
