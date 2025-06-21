From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-distributed-owners: init at 0.1.11
Date: Sat, 21 Jun 2025 08:18:16 +0000
Message-ID: <418605.rc2159975357@nixpkgs.nixlore.dev>
In-Reply-To: <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
References: <418605@nixpkgs.nixlore.dev> <418605.patch.fe178c802f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418605#discussion_r2159975357
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-distributed-owners/package.nix b/pkgs/by-name/gi/github-distributed-owners/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  cargoHash = "sha256-pt/GoXF/uSU78pZqG8PgFe+tlbwZH2qpGQD7jgC52NM=";
> +
> +  meta = with lib; {
> +    description = "A tool for auto generating GitHub compatible CODEOWNERS files from OWNERS files distributed through the file tree";
> +    homepage = "https://github.com/andrewring/github-distributed-owners";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ cameroncuttingedge ];

```suggestion
  meta = {
    description = "A tool for auto generating GitHub compatible CODEOWNERS files from OWNERS files distributed through the file tree";
    homepage = "https://github.com/andrewring/github-distributed-owners";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ cameroncuttingedge ];
```
