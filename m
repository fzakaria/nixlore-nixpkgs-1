From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgres-lsp: 0-unstable-2024-03-24 -> 0.5.0
Date: Sat, 19 Apr 2025 18:19:26 +0000
Message-ID: <395576.rc2051553358@nixpkgs.nixlore.dev>
In-Reply-To: <395576.patch.bccab8b1c7e0@nixpkgs.nixlore.dev>
References: <395576@nixpkgs.nixlore.dev> <395576.patch.bccab8b1c7e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395576#discussion_r2051553358
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgres-lsp/package.nix b/pkgs/by-name/po/postgres-lsp/package.nix
> @@ -2,39 +2,46 @@
> [...]
> +  version = "0.5.0";
>  
>    src = fetchFromGitHub {
>      owner = "supabase";
> -    repo = "postgres_lsp";
> -    rev = "43ca9b675cb152ca7f38cfa6aff6dd2131dfa9a2";
> -    hash = "sha256-n7Qbt9fGzC0CcleAtTWDInPz4oaPjI+pvIPrR5EYJ9U=";
> +    repo = "https://github.com/supabase-community/postgres-language-server";

No need for a github.com URL here, you want this instead:

```
owner = "supabase-community";
repo = "postgres-language-server";
```
