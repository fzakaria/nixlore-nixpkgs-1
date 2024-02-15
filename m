From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptouch-driver: init at 1.7.0
Date: Thu, 15 Feb 2024 18:25:19 +0000
Message-ID: <289111.rc1491438121@nixpkgs.nixlore.dev>
In-Reply-To: <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
References: <289111@nixpkgs.nixlore.dev> <289111.patch.c7639264630e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289111#discussion_r1491438121
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptouch-driver/package.nix b/pkgs/by-name/pt/ptouch-driver/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/OpenPrinting/foomatic-db/blob/${src.rev}/ChangeLog";
> +    description = "Printer Driver for Brother P-touch and QL Label Printers";
> +    downloadPage = "https://github.com/philpem/printer-driver-ptouch";
> +    homepage = "https://github.com/philpem/printer-driver-ptouch";
> +    license = lib.licenses.gpl2Only;
> +    maintainers = with maintainers; [ sascha8a christoph-heiss ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = platforms.linux;
```
