From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Wed, 22 Apr 2026 13:13:20 +0000
Message-ID: <397937.c4296491404@nixpkgs.nixlore.dev>
In-Reply-To: <397937@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#issuecomment-4296491404
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to yet look into what the CI output
> ```
> - Attribute `pkgs.apache-hop` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ap/apache-hop/package.nix.
>  (NPV-164)
> - Attribute `pkgs.apache-hop` is a new package with `__structuredAttrs` unset or set to `false`.
>   Please enable `__structuredAttrs = true;` in pkgs/by-name/ap/apache-hop/package.nix.
>  (NPV-166)
> This PR introduces additional instances of discouraged patterns as listed above. Please fix them before merging.
> ```

means.

Edit: Those attributes are documented at

* https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-__structuredAttrs
* https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-strictDeps

I've now set them to `true` for this package.
