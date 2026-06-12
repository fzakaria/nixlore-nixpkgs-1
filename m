From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkdown: init at 1.6.1
Date: Fri, 12 Jun 2026 01:00:34 +0000
Message-ID: <422160.rc3400021914@nixpkgs.nixlore.dev>
In-Reply-To: <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
References: <422160@nixpkgs.nixlore.dev> <422160.patch.c72f684b1d63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422160#discussion_r3400021914
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkdown/package.nix b/pkgs/by-name/qu/quarkdown/package.nix
> @@ -0,0 +1,126 @@
> [...]
> +    afterEvaluate {
> +      tasks.findByName("ktlintKotlinScriptCheck")?.onlyIf { false }
> +    }
> +    EOF
> +  '';
> +
> +  # TODO: There's still not any good place to put strictDeps IMO; opinions here would be appreciated
> +  strictDeps = true;

Please add __structuredAttrs  if it works. (I have no preference for location.)

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
  
```
