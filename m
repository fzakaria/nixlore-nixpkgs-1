From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerview: init at 2025.0.4
Date: Sat, 15 Mar 2025 07:52:48 +0000
Message-ID: <389987.rc1996634948@nixpkgs.nixlore.dev>
In-Reply-To: <389987.patch.471d27d7ebbc@nixpkgs.nixlore.dev>
References: <389987@nixpkgs.nixlore.dev> <389987.patch.471d27d7ebbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389987#discussion_r1996634948
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "PowerView.py is an alternative for the awesome original PowerView.ps1 script.";
> +    longDescription = ''
> +      PowerView.py is an alternative for the awesome original PowerView.ps1 script.
> +      Most of the modules used in PowerView are available here (some of the flags are changed).
> +      The main goal is to achieve an interactive session without having to repeatedly authenticate to LDAP.
> +    '';
> +    homepage = "https://github.com/aniqfakhrul/powerview.py";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ _0xTheFr34k ];
```
