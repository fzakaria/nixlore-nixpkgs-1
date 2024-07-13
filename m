From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandoc-latex-environment: init at 1.1.6.4
Date: Sat, 13 Jul 2024 00:26:37 +0000
Message-ID: <326672.rc1676576130@nixpkgs.nixlore.dev>
In-Reply-To: <326672@nixpkgs.nixlore.dev>
References: <326672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326672#discussion_r1676576130
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nemosis/default.nix b/pkgs/development/python-modules/nemosis/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [ "nemosis" ];
> +  dontCheck = true; # require network and patching
> +
> +  meta = {
> +    description = "Downloader of historical data published by the Australian Energy Market Operator";
> +    homepage = "https://github.com/UNSW-CEEM/NEMOSIS";
> +    license = lib.licenses.gpl3Plus;

```suggestion
    license = lib.licenses.gpl3Only;
```
There is no reference to "Plus" in the source code.
