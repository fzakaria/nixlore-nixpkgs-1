From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corestore: init at 7.1.0
Date: Mon, 12 May 2025 16:13:39 +0000
Message-ID: <403881.rc2085023187@nixpkgs.nixlore.dev>
In-Reply-To: <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
References: <403881@nixpkgs.nixlore.dev> <403881.patch.9905f0ed3980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403881#discussion_r2085023187
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corestore/package.nix b/pkgs/by-name/co/corestore/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  meta = {
> +    description = "Simple corestore that wraps a random-access-storage module";
> +    homepage = "https://github.com/holepunchto/corestore";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ ];
> +    teams = with lib.teams; [ ngi ];
> +    mainProgram = "corestore";

This is a library and doesn't have an executable

```suggestion
```
