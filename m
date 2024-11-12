From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal-typeracer: 2.1.3 -> 2.1.5
Date: Tue, 12 Nov 2024 00:39:06 +0000
Message-ID: <353503.rc1837339552@nixpkgs.nixlore.dev>
In-Reply-To: <353503.patch.713e0ff3c5dc@nixpkgs.nixlore.dev>
References: <353503@nixpkgs.nixlore.dev> <353503.patch.713e0ff3c5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353503#discussion_r1837339552
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminal-typeracer/default.nix b/pkgs/applications/misc/terminal-typeracer/default.nix
> @@ -1,34 +1,43 @@
> [...]
> -  cargoHash = "sha256-OwbFIbKB/arj+3gq2tfEq8yTKSUPBQNYJNzrWvDv4A4=";
> +  cargoHash = "sha256-SpuZk/o25UpZcgRp4UueexAqvtRgzCN7JYW5Yj9w+0U=";
>  
>    nativeBuildInputs = [ pkg-config ];
>  
> -  buildInputs = [ libgit2 openssl sqlite ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv Security ];
> +  buildInputs =
> +    [

```suggestion
    [
      #libgit2
```
