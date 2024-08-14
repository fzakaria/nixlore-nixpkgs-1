From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gensort: init at 1.5
Date: Wed, 14 Aug 2024 18:05:52 +0000
Message-ID: <333774.rc1717358197@nixpkgs.nixlore.dev>
In-Reply-To: <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
References: <333774@nixpkgs.nixlore.dev> <333774.patch.24111b41c55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333774#discussion_r1717358197
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gensort/package.nix b/pkgs/by-name/ge/gensort/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      The valsort program can be used to validate the sort output file is
> +      correct.
> +    '';
> +    homepage = "https://www.ordinal.com/gensort.html";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.zimeg ];
> +    mainProgram = "gensort";
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
