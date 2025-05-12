From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sql-migrate: init at 1.8.0
Date: Mon, 12 May 2025 20:21:16 +0000
Message-ID: <406562.rc2085383119@nixpkgs.nixlore.dev>
In-Reply-To: <406562.patch.5464d0d811c3@nixpkgs.nixlore.dev>
References: <406562@nixpkgs.nixlore.dev> <406562.patch.5464d0d811c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406562#discussion_r2085383119
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-zk1ryQSjmO1ziZvMeb3BOb5rvZWgbZm39Sz1N9dJ8dM=";
> +  };
> +
> +  vendorHash = "sha256-p/7oKqvbCNWom9q6UaY89GZ4sv0hx1IuzCIw0CH1EwQ=";
> +
> +  meta = {
> +    description = "SQL Schema migration tool for Go. Based on gorp and goose.";

```suggestion
    description = "SQL Schema migration tool for Go. Based on gorp and goose";
```
