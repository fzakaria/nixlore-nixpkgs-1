From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia-mig-parted: init at 0.12.1
Date: Sat, 12 Jul 2025 01:50:08 +0000
Message-ID: <424331.rc2202232039@nixpkgs.nixlore.dev>
In-Reply-To: <424331.patch.09fb7969e39e@nixpkgs.nixlore.dev>
References: <424331@nixpkgs.nixlore.dev> <424331.patch.09fb7969e39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424331#discussion_r2202232039
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-mig-parted/package.nix b/pkgs/by-name/nv/nvidia-mig-parted/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "nvidia-mig-parted";
> +  version = "0.12.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "mig-parted";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
