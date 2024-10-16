From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixedit: init at 1.0.0
Date: Wed, 16 Oct 2024 23:51:12 +0000
Message-ID: <349119.rc1803921774@nixpkgs.nixlore.dev>
In-Reply-To: <349119@nixpkgs.nixlore.dev>
References: <349119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349119#discussion_r1803921774
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    fi
> +
> +    $out/bin/nixedit --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fndov/nixedit";
> +    description = "A NixOS Multipurpose CLI/TUI Utility";

```suggestion
    description = "NixOS Multipurpose CLI/TUI Utility";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
