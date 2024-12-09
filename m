From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Mon, 09 Dec 2024 03:06:14 +0000
Message-ID: <362006.rc1875212822@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1872374469@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1872374469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1875212822
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +      ];
> +    in
> +    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = with lib; {
> +    description = ''
> +      LUCI services and tools in Go which is part of Chromium infra
> +    '';

Because description is expected to be one line. See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description

The above suggestion is not accurate:

```suggestion
    description = "LUCI services and tools in Go which is part of Chromium infra";
```
