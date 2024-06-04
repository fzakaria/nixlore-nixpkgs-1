From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: init at 0.8.9
Date: Tue, 04 Jun 2024 01:59:01 +0000
Message-ID: <315966.rc1625234937@nixpkgs.nixlore.dev>
In-Reply-To: <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev> <315966.patch.fb9ca468ea9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966#discussion_r1625234937
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.der-hammer.info/pages/terminal.html";
> +    changelog = "https://www.der-hammer.info/terminal/CHANGELOG.txt";
> +    description = "A terminal program for serial communication";
> +    # See https://www.der-hammer.info/terminal/LICENSE.txt
> +    license = licenses.unfree;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];

```suggestion
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
