From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tiddit: init at 3.6.1
Date: Sun, 03 Nov 2024 03:48:19 +0000
Message-ID: <312995.rc1826897469@nixpkgs.nixlore.dev>
In-Reply-To: <312995.patch.196f141973be@nixpkgs.nixlore.dev>
References: <312995@nixpkgs.nixlore.dev> <312995.patch.196f141973be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312995#discussion_r1826897469
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/ropebwt2/package.nix b/pkgs/by-name/ro/ropebwt2/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/lh3/ropebwt2";
> +    description = "Incremental construction of FM-index for DNA sequences";
> +    mainProgram = "ropebwt2";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ apraga ];
> +    platforms = platforms.unix;

```suggestion
  meta = {
    homepage = "https://github.com/lh3/ropebwt2";
    description = "Incremental construction of FM-index for DNA sequences";
    mainProgram = "ropebwwith lib; t2";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ apraga ];
    platforms = lib.platforms.unix;
```
