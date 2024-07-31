From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghidra-extensions.ret-sync: init at unstable-2024-05-29
Date: Wed, 31 Jul 2024 23:35:45 +0000
Message-ID: <315672.rc1699213118@nixpkgs.nixlore.dev>
In-Reply-To: <315672.patch.b72d4eb3cebf@nixpkgs.nixlore.dev>
References: <315672@nixpkgs.nixlore.dev> <315672.patch.b72d4eb3cebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315672#discussion_r1699213118
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix b/pkgs/tools/security/ghidra/extensions/ret-sync/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "ret-sync-ghidra";
> +  version = "unstable-2024-05-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "bootleg";
> +    repo = "ret-sync";
> +    rev = "0617c75746ddde7fe2bdbbf880175af8ad27553e";
> +    sha256 = "sha256-+G5ccdHnFL0sHpueuIYwLRU9FhzN658CYqQCHCBwxV4=";

```suggestion
    hash = "sha256-+G5ccdHnFL0sHpueuIYwLRU9FhzN658CYqQCHCBwxV4=";
```
