From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satyrographos: init at 0.0.2.13
Date: Sun, 27 Oct 2024 16:05:59 +0000
Message-ID: <345651.rc1818131766@nixpkgs.nixlore.dev>
In-Reply-To: <345651.patch.efe62b612a8b@nixpkgs.nixlore.dev>
References: <345651@nixpkgs.nixlore.dev> <345651.patch.efe62b612a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345651#discussion_r1818131766
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satyrographos/package.nix b/pkgs/by-name/sa/satyrographos/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/na4zagin3/satyrographos/releases/tag/${src.rev}";
> +    description = "Package manager for SATySFi";
> +    homepage = "https://github.com/na4zagin3/satyrographos";
> +    maintainers = with lib.maintainers; [ momeemt ];
> +    mainProgram = "satyrographos";
> +    license = lib.licenses.lgpl3Only;

```suggestion
    license = lib.licenses.lgpl3Plus;
```
See https://github.com/na4zagin3/satyrographos/blob/master/satyrographos.opam#L11
