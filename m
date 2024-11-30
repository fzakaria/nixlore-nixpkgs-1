From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntfy-sh: add secret file support
Date: Sat, 30 Nov 2024 04:21:58 +0000
Message-ID: <358260.rc1864077032@nixpkgs.nixlore.dev>
In-Reply-To: <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
References: <358260@nixpkgs.nixlore.dev> <358260.patch.bcba9bea2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358260#discussion_r1864077032
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -23,6 +23,46 @@ in
> [...]
> +      default = "";
> +      description = ''
> +        The password for the SMTP sender.
> +        For improved security, consider using 'smtpSenderPassFile' instead
> +        which keeps credentials out of the Nix store.
> +      '';
> +    };
> +

```suggestion
```

Not used.
