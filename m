From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Fri, 17 Nov 2023 20:29:21 +0000
Message-ID: <265789.rc1397852760@nixpkgs.nixlore.dev>
In-Reply-To: <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev> <265789.patch.a3c12b75e543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#discussion_r1397852760
X-GitHub-Login: panicgh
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

You removed `click-aliases`, but it seems it is still in use: https://github.com/Nitrokey/pynitrokey/blob/v0.4.41/pyproject.toml#L41

```suggestion
    certifi
    cffi
    click
    click-aliases
    cryptography
    ecdsa
    fido2
    frozendict
    importlib-metadata
    intelhex
    nethsm
    nkdfu
    protobuf
    pyserial
    python-dateutil
    pyusb
    requests
    semver
    spsdk
    tlv8
    tqdm
    typing-extensions
```
