From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antares: init at 0.7.22
Date: Wed, 27 Mar 2024 11:36:51 +0000
Message-ID: <299465.rc1540944156@nixpkgs.nixlore.dev>
In-Reply-To: <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
References: <299465@nixpkgs.nixlore.dev> <299465.patch.c4e06020b4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299465#discussion_r1540944156
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antares/package.nix b/pkgs/by-name/an/antares/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  postInstall = ''
> +    makeWrapper ${electron}/bin/electron $out/bin/${pname} \
> +      --add-flags $out/lib/node_modules/${pname}/main.js
> +  '';
> +
> +  meta = with lib; {
> +    description = "A modern, fast and productivity driven SQL client with a focus in UX ";

```suggestion
    description = "A modern, fast and productivity driven SQL client with a focus in UX";
```
