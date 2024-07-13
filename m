From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picocrypt-cli: init at 2.04
Date: Sat, 13 Jul 2024 08:23:07 +0000
Message-ID: <326360.rc1676784733@nixpkgs.nixlore.dev>
In-Reply-To: <326360.patch.596adef98132@nixpkgs.nixlore.dev>
References: <326360@nixpkgs.nixlore.dev> <326360.patch.596adef98132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326360#discussion_r1676784733
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = {
> +    description = "A command-line interface for Picocrypt";
> +    homepage = "https://github.com/Picocrypt/CLI";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ arthsmn ];
> +    mainProgram = "picocrypt";
> +    platforms = lib.platforms.all;

```suggestion
```
Default is fine here https://github.com/NixOS/nixpkgs/blob/084fddb13f1275c630361b7d2eae5a79f8478504/pkgs/build-support/go/module.nix#L314
