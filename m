From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: init at 2023.10.7
Date: Sun, 07 Jan 2024 13:34:35 +0000
Message-ID: <271885.rc1444007468@nixpkgs.nixlore.dev>
In-Reply-To: <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
References: <271885@nixpkgs.nixlore.dev> <271885.patch.3d9a9b12aba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271885#discussion_r1444007468
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  meta = with lib; {
> +    description = "The authentication glue you need";
> +    changelog = "https://github.com/goauthentik/authentik/releases/tag/version%2F${version}";
> +    homepage = "https://goauthentik.io/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jvanbruegge ];

```suggestion
    maintainers = with maintainers; [ jvanbruegge ];
    mainProgram = "ak";
```
