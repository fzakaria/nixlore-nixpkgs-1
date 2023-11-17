From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Fri, 17 Nov 2023 23:23:59 +0000
Message-ID: <265789.rc1397985662@nixpkgs.nixlore.dev>
In-Reply-To: <265789.rc1397852760@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.rc1397852760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1397985662
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pynitrokey/default.nix b/pkgs/tools/security/pynitrokey/default.nix
> @@ -4,47 +4,50 @@
> [...]
>      tlv8
>      typing-extensions
> +    pyserial
> +    protobuf
> +    click-aliases
> +    semver
> +    nethsm
>      importlib-metadata

I just re-ordered the dependencies to match the ordering in the pynitrokey/pyproject.toml so that it's easier to copy paste them. click-aliases is still there.
