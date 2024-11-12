From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: init at 1.22.2
Date: Tue, 12 Nov 2024 16:12:56 +0000
Message-ID: <346845.rc1838381720@nixpkgs.nixlore.dev>
In-Reply-To: <346845.patch.f543565191f1@nixpkgs.nixlore.dev>
References: <346845@nixpkgs.nixlore.dev> <346845.patch.f543565191f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346845#discussion_r1838381720
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "coroot-node-agent";
> +    rev = "v${version}";
> +    hash = "sha256-gnGYZtH/WGhGL6ehwiu6cHc4scG9mrRcfVzRaijLrWU=";
> +  };
> +
> +  vendorHash = "sha256-OZj3t8eFDbk2zZ+zGlgV8o9VC4/vYalIEm2dhD2JwK8=";
> +
> +  nativeBuildInputs = [ ];

```suggestion
```
