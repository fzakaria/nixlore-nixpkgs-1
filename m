From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gqmqtt: init at 0.2.0-alpha
Date: Sun, 01 Dec 2024 03:08:23 +0000
Message-ID: <360312.rc1864715494@nixpkgs.nixlore.dev>
In-Reply-To: <360312.patch.96cd7a15b69c@nixpkgs.nixlore.dev>
References: <360312@nixpkgs.nixlore.dev> <360312.patch.96cd7a15b69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360312#discussion_r1864715494
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gq/gqmqtt/package.nix b/pkgs/by-name/gq/gqmqtt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "klumw";
> +    repo = "gqmqtt";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-4FV2Z3eow69v/Z6sfVfJew/N8ceiXX+JtvLidmiysPk=";
> +  };
> +
> +  vendorHash = "sha256-4kT3dswD+Zlgal/kt3jOclDKkrBNXOZqvSPXg79TqX0=";
> +

```suggestion

  passthru = {
    updateScript = nix-update-script { };
  };

```

You may want to add an update script to help with maintenance
