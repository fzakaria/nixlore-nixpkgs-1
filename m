From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feather: init at 2.5.2
Date: Sun, 05 Nov 2023 22:44:20 +0000
Message-ID: <265694.rc1382664658@nixpkgs.nixlore.dev>
In-Reply-To: <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
References: <265694@nixpkgs.nixlore.dev> <265694.patch.1e0e27fbba0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265694#discussion_r1382664658
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feather/package.nix b/pkgs/by-name/fe/feather/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A free Monero desktop wallet";
> +    homepage = "https://featherwallet.org/";
> +    changelog = "https://featherwallet.org/changelog/";
> +    platforms = platforms.linux;
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ surfaceflinger ];

```suggestion
    mainProgram = "feather";
    maintainers = with maintainers; [ surfaceflinger ];
```
