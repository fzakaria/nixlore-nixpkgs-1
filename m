From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 23:49:20 +0000
Message-ID: <422909.rc2188741553@nixpkgs.nixlore.dev>
In-Reply-To: <422909.patch.7177cb151724@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.patch.7177cb151724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2188741553
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/spam-filter.nix b/pkgs/by-name/st/stalwart-mail/spam-filter.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Spam Filter Rules";

I think I would at least mention this is related to stalwart

```suggestion
    description = "Stalwart Mail Spam Filter Rules";
```

Alternatively, like the webadmin module:

```suggestion
    description = "Secure & modern all-in-one mail server Stalwart (spam-filter module)";
```
