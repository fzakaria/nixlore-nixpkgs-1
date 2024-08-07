From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: init at 2.1.1
Date: Wed, 07 Aug 2024 18:24:16 +0000
Message-ID: <331862.rc1707616948@nixpkgs.nixlore.dev>
In-Reply-To: <331862.rc1707409860@nixpkgs.nixlore.dev>
References: <331862@nixpkgs.nixlore.dev> <331862.rc1707409860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331862#discussion_r1707616948
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gk/gk-cli/package.nix b/pkgs/by-name/gk/gk-cli/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        base_url = "https://github.com/gitkraken/gk-cli/releases/download/v${finalAttrs.version}/gk_${finalAttrs.version}_";
> +      in
> +      {
> +        armv6l-linux = fetchzip {
> +          url = "${base_url}Linux_arm.zip";
> +          hash = "sha256-8d3kzccSw9KszZoTjMNIExQOols/sDQprlqVojk1Eec=";
> +          stripRoot = false;
> +        };

Nothing, it has all the visibility that I'm aware of (approvals label and mentioned in discourse), all checks have passed, except for darwin, which usually take quite some time, hence my earlier nixpkgs-review on `aarch64-darwin`.
The only thing that's left is someone with commit rights to this repo coming across this PR 🙂 
Should be merged in the next few days and within a fortnight at most.
