From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enroot: init at 3.5.0
Date: Sat, 24 May 2025 13:32:09 +0000
Message-ID: <410375.rc2105822413@nixpkgs.nixlore.dev>
In-Reply-To: <410375.patch.4ed60fd7aa45@nixpkgs.nixlore.dev>
References: <410375@nixpkgs.nixlore.dev> <410375.patch.4ed60fd7aa45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410375#discussion_r2105822413
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/enroot/package.nix b/pkgs/by-name/en/enroot/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    flock
> +  ];
> +
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Simple yet powerful tool to turn traditional container/OS images into unprivileged sandboxes.";

```suggestion
    description = "Simple yet powerful tool to turn traditional container/OS images into unprivileged sandboxes";
```
