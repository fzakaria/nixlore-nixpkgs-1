From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/weblate: improve smtp setup; make local postgresql optional; fix
Date: Sun, 26 Jan 2025 12:48:55 +0000
Message-ID: <367522.rc1929765293@nixpkgs.nixlore.dev>
In-Reply-To: <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
References: <367522@nixpkgs.nixlore.dev> <367522.patch.5c10bbf1b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367522#discussion_r1929765293
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -176,10 +187,20 @@ in
>  
>        smtp = {
>          enable = lib.mkEnableOption "Weblate SMTP support";
> +
> +        from = lib.mkOption {
> +          description = "E-Mail from name.";

```suggestion
          description = "The from address being used in sent emails.";
```
