From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] tacentview: init at 1.0.46
Date: Mon, 23 Sep 2024 03:35:24 +0000
Message-ID: <341239.rc1770742266@nixpkgs.nixlore.dev>
In-Reply-To: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev> <341239.patch.992670d21767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239#discussion_r1770742266
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "An image and texture viewer";
> +    homepage = "https://github.com/bluescan/tacentview";
> +    license = lib.licenses.isc;
> +    maintainers = [ lib.maintainers.PopeRigby ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "tacentview";
```
