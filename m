From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-{sync,challenger}: add aliases
Date: Wed, 25 Sep 2024 15:34:02 +0000
Message-ID: <339528.rc1775463634@nixpkgs.nixlore.dev>
In-Reply-To: <339528.patch.7edb25d28418@nixpkgs.nixlore.dev>
References: <339528@nixpkgs.nixlore.dev> <339528.patch.7edb25d28418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339528#discussion_r1775463634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1469,6 +1470,7 @@ mapAliases ({
>    swtpm-tpm2 = swtpm; # Added 2021-02-26
>    Sylk = sylk; # Added 2024-06-12
>    symbiyosys = sby; # Added 2024-08-18
> +  sync = throw "'sync' has been renamed to/replaced by 'taler-sync'"; # Added 2024-09-04

```suggestion
  sync = taler-sync; # Added 2024-09-04
```
