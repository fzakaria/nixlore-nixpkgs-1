From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: init at 1.7.33
Date: Sat, 02 Mar 2024 13:23:17 +0000
Message-ID: <292694.rc1509965745@nixpkgs.nixlore.dev>
In-Reply-To: <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
References: <292694@nixpkgs.nixlore.dev> <292694.patch.c0fe0d98b9d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292694#discussion_r1509965745
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      $out/bin/${finalAttrs.pname}
> +    wrapProgram $out/bin/${finalAttrs.pname} --chdir "$out"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ballistica.net/";
> +    description = "A party game to blow up your friends in various minigames from CTF to hockey.";

```suggestion
    description = "A party game to blow up your friends in various minigames from CTF to hockey";
```
