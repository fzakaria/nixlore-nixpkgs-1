From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cgal: init at 5.6.1.post202403291426
Date: Mon, 30 Sep 2024 10:13:54 +0000
Message-ID: <344966.rc1780810586@nixpkgs.nixlore.dev>
In-Reply-To: <344966.patch.fc958cc14689@nixpkgs.nixlore.dev>
References: <344966@nixpkgs.nixlore.dev> <344966.patch.fc958cc14689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344966#discussion_r1780810586
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cgal/default.nix b/pkgs/development/python-modules/cgal/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    )
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "CGAL bindings using SWIG";
> +    homepage = "https://github.com/CGAL/cgal-swig-bindings";
> +    license = lib.licenses.gpl3Only;

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/CGAL/cgal-swig-bindings/blob/211c77ee99b579c62e3236f011926a11d4b5637a/SWIG_CGAL/Python/Input_iterator_wrapper.h#L3

besides this lgtm
