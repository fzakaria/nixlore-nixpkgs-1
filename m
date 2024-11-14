From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Thu, 14 Nov 2024 15:35:47 +0000
Message-ID: <329349.rc1842435531@nixpkgs.nixlore.dev>
In-Reply-To: <329349.rc1836861034@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.rc1836861034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1842435531
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    repo = "aicommit2";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-/bl0Qo4y3rDdGXIKTdjC5wtbeW1NUaIMkw5uzSQ+8Dk=";
> +  };
> +
> +  pnpmDeps = pnpm.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-y3IftcRhsDDyMZ2AE07WyY94mp0j6M6UVno7Qp8d/G8=";

And please rebase to master
https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1807919339
