From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 12.5.0 -> 12.5.2
Date: Wed, 21 May 2025 18:00:06 +0000
Message-ID: <407323.rc2100878508@nixpkgs.nixlore.dev>
In-Reply-To: <407323.patch.9d80569f4671@nixpkgs.nixlore.dev>
References: <407323@nixpkgs.nixlore.dev> <407323.patch.9d80569f4671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407323#discussion_r2100878508
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
> @@ -51,13 +51,13 @@ in
> [...]
> +  version = "12.5.2";
>  
>    src = fetchFromGitHub {
>      owner = "vmware";
>      repo = "open-vm-tools";
> -    rev = "stable-${finalAttrs.version}";
> -    hash = "sha256-pjMXhVN4xdmPCk1Aeb83VZjDJ1t1mb9wryC6h3O+Qvc=";
> +    tag = finalAttrs.version;

I don't see a `12.5.2` in the repo. Shouldn't this be prefixed with `stable-`?
