From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptext: init at 0-unstable-2024-08-19
Date: Sat, 02 Nov 2024 15:05:57 +0000
Message-ID: <336396.rc1826584876@nixpkgs.nixlore.dev>
In-Reply-To: <336396.patch.c90e16241c5c@nixpkgs.nixlore.dev>
References: <336396@nixpkgs.nixlore.dev> <336396.patch.c90e16241c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336396#discussion_r1826584876
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/ptext/package.nix b/pkgs/by-name/pt/ptext/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  preInstall = "mkdir -p $out/{bin,share/man/man1}";
> +
> +  meta = {
> +    description = "Nano like text editor built with pure C ";
> +    homepage = "https://github.com/proh14/ptext";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    mainProgram = "ptext";
```
