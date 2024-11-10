From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] namida: init at 0.5.0
Date: Sun, 10 Nov 2024 16:53:50 +0000
Message-ID: <346285.rc1835739090@nixpkgs.nixlore.dev>
In-Reply-To: <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
References: <346285@nixpkgs.nixlore.dev> <346285.patch.a88b7dad231c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346285#discussion_r1835739090
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/namida/package.nix b/pkgs/by-name/na/namida/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    hash = "sha256-pflucKCzfM3Fc2+M8GNq3fsTCln+9bHBGb7/mv/GKVs=";
> +  };
> +  cargoHash = "sha256-FT5pxu40A8CSPL0pd1EVK+Ti80F3pdNvh5ojKNlz9Rc=";
> +
> +  patches = [
> +    # Needed for rustc/cargo < 1.80
> +    # std::mem::size_of
> +    ./client_get_mem_size_of.patch

```suggestion
```
nixpkgs has newer Rust
