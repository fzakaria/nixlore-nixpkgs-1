From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ginko: init at 0.0.8
Date: Mon, 17 Feb 2025 13:39:43 +0000
Message-ID: <382791.rc1958260000@nixpkgs.nixlore.dev>
In-Reply-To: <382791.patch.0270ce345450@nixpkgs.nixlore.dev>
References: <382791@nixpkgs.nixlore.dev> <382791.patch.0270ce345450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382791#discussion_r1958260000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/ginko/package.nix b/pkgs/by-name/gi/ginko/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-lk+iZclni6jAkvN5/62YobFBAdwTUOfd5v7Fs8M6MQo=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-7VwvFDjwUZechUrkxnXPFN6aMkr9KJkV81rpOZJHr8E=";
> +
> +  meta = {
> +    description = "A device-tree source parser, analyzer and language server.";

```suggestion
    description = "Device-tree source parser, analyzer and language server";
```
