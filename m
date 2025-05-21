From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 14:31:08 +0000
Message-ID: <409314.rc2100453752@nixpkgs.nixlore.dev>
In-Reply-To: <409314.patch.fa78a47b47fd@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.patch.fa78a47b47fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100453752
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -973,6 +973,7 @@ in
>    ollama-cuda = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-cuda.nix;
>    ollama-rocm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-rocm.nix;
>    ombi = handleTest ./ombi.nix { };
> +  omnom = handleTest ./omnom.nix { };

```suggestion
  omnom = runTest ./omnom.nix;
```

See https://github.com/NixOS/nixpkgs/issues/386873
