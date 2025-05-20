From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 15:45:50 +0000
Message-ID: <405607.rc2098313593@nixpkgs.nixlore.dev>
In-Reply-To: <405607.patch.b6f51cf13d46@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.patch.b6f51cf13d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098313593
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -81,6 +81,8 @@ in
>        type = lib.types.str;
>      };
>  
> +    # NOTE: davis does not support php 8.4 yet
> +    #       https://github.com/tchapi/davis/issues/195

```suggestion
```
I think this comment is unnecessary. Let the package handle internal dependencies of davis.
