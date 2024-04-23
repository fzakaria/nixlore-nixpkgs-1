From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vale-ls: init at 0.3.7-unstable-2024-03-13
Date: Tue, 23 Apr 2024 20:28:48 +0000
Message-ID: <304375.rc1576856878@nixpkgs.nixlore.dev>
In-Reply-To: <304375.patch.660c517c2d7a@nixpkgs.nixlore.dev>
References: <304375@nixpkgs.nixlore.dev> <304375.patch.660c517c2d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304375#discussion_r1576856878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LSP implementation for the Vale command-line tool";
> +    homepage = "https://github.com/errata-ai/vale-ls";
> +    license = licenses.mit;
> +    mainProgram = "vale-ls";
> +    maintainers = with maintainers; [ foo-dogsquared jansol ];
> +    platforms = platforms.unix;

```suggestion
```
that is the default for buildRustPackage
