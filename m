From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabiew: init at 0.3.4
Date: Wed, 29 May 2024 21:00:25 +0000
Message-ID: <315711.rc1619470058@nixpkgs.nixlore.dev>
In-Reply-To: <315711.patch.6179c67369d7@nixpkgs.nixlore.dev>
References: <315711@nixpkgs.nixlore.dev> <315711.patch.6179c67369d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315711#discussion_r1619470058
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabiew/package.nix b/pkgs/by-name/ta/tabiew/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-CMqMn29j70f/3YFWtWkW8J5dCxXf5HtaIrl2yudipTQ=";
> +
> +  outputs = [ "out" ];
> +
> +  meta = {
> +    description = "Lightweight, terminal-based application to view and query delimiter separated value formatted documents, such as CSV and TSV files.";

```suggestion
    description = "Lightweight, terminal-based application to view and query delimiter separated value formatted documents, such as CSV and TSV files";
```
