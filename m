From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:44:13 +0000
Message-ID: <409878.rc3237337831@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.36114916a325@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.36114916a325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237337831
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
> @@ -0,0 +1,523 @@
> [...]
> +        Path to the Django secret key.
> +
> +        The key can be generated using:
> +        ```
> +        python3 -c 'import secrets; print(secrets.token_hex())'
> +        ```
> +
> +        If not set, the secret key will be automatically generated.

```suggestion
        :::{.note}
        If not specified, a secret key is automatically generated and stored in the state directory.
        :::
```
