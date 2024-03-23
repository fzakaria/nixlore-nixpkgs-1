From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Sat, 23 Mar 2024 23:19:15 +0000
Message-ID: <297238.rc1536706480@nixpkgs.nixlore.dev>
In-Reply-To: <297238.patch.fedd84da415f@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev> <297238.patch.fedd84da415f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#discussion_r1536706480
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fido2luks/package.nix b/pkgs/by-name/fi/fido2luks/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Decrypt your LUKS partition using a FIDO2 compatible authenticator";
> +    homepage = "https://github.com/shimunn/fido2luks";
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [
> +      prusnak

```suggestion
```

Please remove me from maintainers. I do not use fido2luks anymore.
