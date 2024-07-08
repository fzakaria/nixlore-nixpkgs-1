From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/by-name: document toplevel argument restrictions
Date: Mon, 08 Jul 2024 11:48:02 +0000
Message-ID: <325262.rc1668481295@nixpkgs.nixlore.dev>
In-Reply-To: <325262.rc1667789690@nixpkgs.nixlore.dev>
References: <325262@nixpkgs.nixlore.dev> <325262.rc1667789690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325262#discussion_r1668481295
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -76,6 +76,17 @@ and override its value in [`pkgs/top-level/all-packages.nix`](../top-level/all-p
>  }
>  ```
>  
> +### Toplevel argument restrictions
> +The list of toplevel arguments should be restricted to packages defined in the

I am saying that `with-shell` is an existing package, and because of `callPackage` no one can use `with-shell` as a simple Boolean flag.
