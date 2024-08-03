From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.jianpu-ly: init at 1.801
Date: Sat, 03 Aug 2024 01:18:02 +0000
Message-ID: <328894.rc1702425954@nixpkgs.nixlore.dev>
In-Reply-To: <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
References: <328894@nixpkgs.nixlore.dev> <328894.patch.ff0cde38b126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328894#discussion_r1702425954
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jianpu-ly/default.nix b/pkgs/development/python-modules/jianpu-ly/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  # no tests in shipped with upstream
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://ssb22.user.srcf.net/mwrhome/jianpu-ly.html";
> +    description = "jianpu-ly is a Python program that assists with printing jianpu";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ ifurther ];

```suggestion
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ ifurther ];
```
