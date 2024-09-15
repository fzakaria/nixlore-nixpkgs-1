From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sgdboop: init at 1.2.8
Date: Sun, 15 Sep 2024 08:13:09 +0000
Message-ID: <341468.rc1759991890@nixpkgs.nixlore.dev>
In-Reply-To: <341468.patch.7db19a922e76@nixpkgs.nixlore.dev>
References: <341468@nixpkgs.nixlore.dev> <341468.patch.7db19a922e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341468#discussion_r1759991890
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canvasdraw/package.nix b/pkgs/by-name/ca/canvasdraw/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    install -m644 ../include/* "$out/include"
> +  '';
> +
> +  meta = {
> +    description = "C platform-independent graphics library, aka canvasdraw";
> +    homepage = "http://www.tecgraf.puc-rio.br/cd/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.saturn745 ];

```suggestion
    maintainers = with lib.maintainers; [ saturn745 ];
```
