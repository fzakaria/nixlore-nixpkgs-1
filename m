From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sha2wordlist: init at unstable-2023-02-20
Date: Mon, 13 Nov 2023 08:22:21 +0000
Message-ID: <266727.rc1390746271@nixpkgs.nixlore.dev>
In-Reply-To: <266727.patch.ba12e9a8f236@nixpkgs.nixlore.dev>
References: <266727@nixpkgs.nixlore.dev> <266727.patch.ba12e9a8f236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266727#discussion_r1390746271
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sha2wordlist/package.nix b/pkgs/by-name/sh/sha2wordlist/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    mkdir -p $out/bin
> +    install -m 755 sha2wordlist $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    description = "Display SHA-256 as PGP words";
> +    homepage = "https://github.com/kirei/sha2wordlist";
> +    maintainers = with lib.maintainers; [ baloo ];

```suggestion
    maintainers = with maintainers; [ baloo ];
```
`lib` attributes are already in scope
