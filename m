From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Mon, 09 Jun 2025 00:51:07 +0000
Message-ID: <414584.rc2134879080@nixpkgs.nixlore.dev>
In-Reply-To: <414584.rc2134872998@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.rc2134872998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134879080
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    repo = "quint";
> +    tag = "v${quintVersion}";
> +    hash = "sha256-CYQesIoDlIGCKXIJ/hpZqOZBVd19Or5VEKVERchJz68=";
> +  };
> +
> +  # Build the Quint CLI from source
> +  quintCLI = buildNpmPackage {
> +    name = "quint";

Ok, I now have
```nix
name = "quint";
pname = "quint-cli";
```

Is that good? Again, I can't remove `name` as I get an error about the missing attribute.
