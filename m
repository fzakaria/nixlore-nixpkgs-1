From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Thu, 15 Feb 2024 18:57:21 +0000
Message-ID: <289111.rc1491475855@nixpkgs.nixlore.dev>
In-Reply-To: <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1491475855
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    rev = "v1.7";
> +    hash = "sha256-3ZotSHn7lERp53hAzx47Ct/k565rEoensCcltwX/Xls=";
> +  };
> +
> +  patches = [
> +    # Fixes some invalid XML file that otherwise causes a build failure
> +    (fetchpatch {
> +      name = "fix-brother-ql-600.xml";

```suggestion
      name = "fix-brother-ql-600.patch";
```
