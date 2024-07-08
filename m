From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add electron-chromedriver
Date: Mon, 08 Jul 2024 08:44:02 +0000
Message-ID: <309387.rc1668232706@nixpkgs.nixlore.dev>
In-Reply-To: <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
References: <309387@nixpkgs.nixlore.dev> <309387.patch.2c2f88fb63ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309387#discussion_r1668232706
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/chromedriver/generic.nix b/pkgs/development/tools/electron/chromedriver/generic.nix
> @@ -0,0 +1,98 @@
> [...]
> +      input, JavaScript execution, and more. ChromeDriver is a standalone
> +      server that implements the W3C WebDriver standard. This is
> +      an unofficial build of ChromeDriver compiled by the Electronjs
> +      project.
> +    '';
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ liammurphy14 ];

```suggestion
    maintainers = with maintainers; [ liammurphy14 yayayayaka ];
```

Since this will become part of the whole electron packaging in nixpkgs, you can add me as maintainer as well.
