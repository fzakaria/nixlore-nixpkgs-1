From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 15:51:51 +0000
Message-ID: <368929.rc1991803906@nixpkgs.nixlore.dev>
In-Reply-To: <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev> <368929.patch.08d3f6944a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#discussion_r1991803906
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/ldk-node-go/default.nix b/pkgs/by-name/al/albyhub/ldk-node-go/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [ ldkNode ];
> +
> +  meta = {
> +    description = "Experimental Go bindings for LDK-node";
> +    homepage = "https://github.com/getAlby/ldk-node-go";
> +    license = lib.licenses.unlicense; # https://github.com/getAlby/ldk-node-go/issues/27

```suggestion
    license = lib.licenses.unfree; # https://github.com/getAlby/ldk-node-go/issues/27
```
No license = unfree (unlicense is a specific license)
