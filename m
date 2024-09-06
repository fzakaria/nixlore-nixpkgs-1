From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scmutils: init at 20230902
Date: Fri, 06 Sep 2024 21:28:36 +0000
Message-ID: <340184.rc1747737402@nixpkgs.nixlore.dev>
In-Reply-To: <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
References: <340184@nixpkgs.nixlore.dev> <340184.patch.f257eded3e1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340184#discussion_r1747737402
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scmutils/package.nix b/pkgs/by-name/sc/scmutils/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    echo "#!$SHELL" > $out/bin/edwin-scmutils
> +    echo "$CMD" "--edit" "\$@" >> $out/bin/edwin-scmutils
> +    chmod uog+rx "$out/bin/scmutils" "$out/bin/edwin-scmutils"
> +    ln -r -s "$out/bin/edwin-scmutils" "$out/bin/mechanics"
> +  '';
> +
> +  meta = {
> +    description = "Scheme library for mathematical physics.";

```suggestion
    description = "Scheme library for mathematical physics";
```
