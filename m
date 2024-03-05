From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taplo: 0.8.1 -> 0.9.0
Date: Tue, 05 Mar 2024 14:58:22 +0000
Message-ID: <293414.rc1512974596@nixpkgs.nixlore.dev>
In-Reply-To: <293414.patch.1c85d220c969@nixpkgs.nixlore.dev>
References: <293414@nixpkgs.nixlore.dev> <293414.patch.1c85d220c969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293414#discussion_r1512974596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/taplo/default.nix b/pkgs/development/tools/taplo/default.nix
> @@ -1,24 +1,32 @@
> [...]
>      inherit version;
>      pname = "taplo-cli";
> -    sha256 = "sha256-evNW6OA7rArj0TvOaQgktcQy0tWnel3ZL+ic78e6lOk=";
> +    sha256 = "sha256-vvb00a6rppx9kKx+pzObT/hW/IsG6RyYFEDp9M5gvqc=";
>    };
>  
> -  cargoSha256 = "sha256-jeLjoqEieR96mUZQmQtv7P78lmOaF18ruVhZLi/TieQ=";
> +  cargoSha256 = "sha256-oT7U9htu7J22MqLZb+YXohlB1CVGxHGQvHJu18PeLf8=";

```suggestion
  cargoHash = "sha256-oT7U9htu7J22MqLZb+YXohlB1CVGxHGQvHJu18PeLf8=";
```
