From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textcompare: init at 0.1.2
Date: Sun, 06 Apr 2025 04:29:08 +0000
Message-ID: <396190.rc2030033916@nixpkgs.nixlore.dev>
In-Reply-To: <396190.rc2030032955@nixpkgs.nixlore.dev>
References: <396190@nixpkgs.nixlore.dev> <396190.rc2030032955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396190#discussion_r2030033916
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/textcompare/package.nix b/pkgs/by-name/te/textcompare/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Simple desktop app to compare old and new text";
> +    homepage = "https://github.com/josephmawa/TextCompare";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ iamanaws ];
> +    mainProgram = "io.github.josephmawa.TextCompare";

```
[haylin@zenlin:~/nixos/nixpkgs]$ rg 'mainProgram = "io\.github'
pkgs/by-name/kh/khronos/package.nix
57:    mainProgram = "io.github.lainsce.Khronos";

pkgs/by-name/pl/planify/package.nix
82:    mainProgram = "io.github.alainm23.planify";

pkgs/by-name/co/concessio/package.nix
63:    mainProgram = "io.github.ronniedroid.concessio";

pkgs/by-name/de/design/package.nix
57:    mainProgram = "io.github.dubstar_04.design";

pkgs/by-name/do/dosage-tracker/package.nix
62:    mainProgram = "io.github.diegopvlk.Dosage";

pkgs/by-name/no/notejot/package.nix
62:    mainProgram = "io.github.lainsce.Notejot";
```
Hm there are a few other applications producing binaries named like this, I still /really/ don't like it
