From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gel: 7.0.3 -> 7.2.0
Date: Mon, 21 Apr 2025 02:16:19 +0000
Message-ID: <400314.rc2051879308@nixpkgs.nixlore.dev>
In-Reply-To: <400314.patch.8e9f0dc3f65d@nixpkgs.nixlore.dev>
References: <400314@nixpkgs.nixlore.dev> <400314.patch.8e9f0dc3f65d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400314#discussion_r2051879308
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
> @@ -16,19 +16,19 @@
> [...]
> +  version = "7.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "geldata";
>      repo = "gel-cli";
>      tag = "v${version}";
> -    hash = "sha256-QP4LtLgF2OWCsPCFzpLR8k/RetfEevSd8Uv/PciHCwk=";
> +    hash = "sha256-dqBXtCLES7k8sj7ZJ8igo/RCnZQyL/MuXRtLgTJ/H8E=";

I confirmed this src change in locally.
```suggestion
    hash = "sha256-HqMfReKt1Gl2c7ectgcW514ARCgfNi8PaykvKJUZirY=";
```
also see: https://github.com/NixOS/nixpkgs/pull/400314/checks?check_run_id=40849820314
