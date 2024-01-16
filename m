From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruteforce-wallet: init at 1.5.3
Date: Tue, 16 Jan 2024 21:33:03 +0000
Message-ID: <281302.rc1454069191@nixpkgs.nixlore.dev>
In-Reply-To: <281302.patch.5cbebeeb84d8@nixpkgs.nixlore.dev>
References: <281302@nixpkgs.nixlore.dev> <281302.patch.5cbebeeb84d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281302#discussion_r1454069191
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruteforce-wallet/package.nix b/pkgs/by-name/br/bruteforce-wallet/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    description = "Try to find password of encrypted cryptocurrency wallet";
> +    homepage = "https://github.com/glv2/bruteforce-wallet";
> +    changelog = "https://github.com/glv2/bruteforce-wallet/blob/${src.rev}/NEWS";
> +    license = licenses.gpl3Only;

License is [`GPL3+`](https://github.com/glv2/bruteforce-wallet/blob/master/src/bruteforce-wallet.c#L6C1-L9C38).

```suggestion
    license = licenses.gpl3Plus;
```
