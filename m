From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kontemplate: migrate to buildGoModule
Date: Thu, 13 Jun 2024 18:51:05 +0000
Message-ID: <318627.rc1638736572@nixpkgs.nixlore.dev>
In-Reply-To: <318627.rc1638647964@nixpkgs.nixlore.dev>
References: <318627@nixpkgs.nixlore.dev> <318627.rc1638647964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318627#discussion_r1638736572
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kontemplate/package.nix b/pkgs/by-name/ko/kontemplate/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  vendorHash = "sha256-xPGVM2dq5fAVOiuodOXhDm3v3k+ncNLhlk6aCtF5S9E=";
> +
> +  meta = {
> +    description = "Extremely simple Kubernetes resource templates";
> +    mainProgram = "kontemplate";
> +    homepage = "https://code.tvl.fyi/about/ops/kontemplate";
> +    downloadPage = "https://github.com/tazjin/kontemplate/releases";

The Download Page?
