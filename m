From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.100.1 -> 1.103.0
Date: Sun, 20 Jul 2025 20:19:44 +0000
Message-ID: <425104.rc2217944622@nixpkgs.nixlore.dev>
In-Reply-To: <425104.patch.56262f8461e1@nixpkgs.nixlore.dev>
References: <425104@nixpkgs.nixlore.dev> <425104.patch.56262f8461e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425104#discussion_r2217944622
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -17,19 +17,19 @@
> [...]
> +    hash = "sha256-3Dob4GLTyM6QbdWQBIfC/5rSlM1olYsAFwHS3zwxCj0=";
>    };
>  
>    pnpmDeps = pnpm_10.fetchDeps {
>      inherit (finalAttrs) pname version src;
> +    hash = "sha256-LierbGPkVIy5/2vtBl94TQcSpmNX9OUDMntDdo5BeiU=";
>      fetcherVersion = 1;
> -    hash = "sha256-HzJej2Mt110n+1KX0wzuAn6j69zQOzI42EGxQB6PYbc=";

Please keep the order: `fetcherVersion` should come before `hash`
(this is to be consistent with https://github.com/NixOS/nixpkgs/pull/422975#discussion_r2204693393)
