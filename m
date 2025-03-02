From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Abnes-font: init 1.0.0
Date: Sun, 02 Mar 2025 01:21:41 +0000
Message-ID: <386241.rc1976519854@nixpkgs.nixlore.dev>
In-Reply-To: <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev> <386241.patch.5cceda2be9cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241#discussion_r1976519854
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    cp -p $src/Misc/License.txt $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Abnes Font made by 177 Studio free only for indivduals";

```suggestion
    description = "Font made by 177 Studio free only for individuals";
```
Please take a look at the [documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) for the `meta.description` requirements.
