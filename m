From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 07 Jun 2025 05:56:57 +0000
Message-ID: <404045.rc2133432511@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.f0e483d06dd2@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.f0e483d06dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2133432511
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/passfail2/default.nix b/pkgs/games/anki/addons/passfail2/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = ''
> +      Replaces the default Anki review buttons with only two options:
> +      “Fail” and “Pass”
> +    '';
> +    homepage = "https://github.com/lambdadog/passfail2";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/lambdadog/passfail2/blob/master/passfail2.py#L9
