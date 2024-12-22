From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apptainer, singularity: deprecate workarounds for vendorHash overriding
Date: Sun, 22 Dec 2024 00:41:04 +0000
Message-ID: <352756.rc1894708952@nixpkgs.nixlore.dev>
In-Reply-To: <352756.rc1894694631@nixpkgs.nixlore.dev>
References: <352756@nixpkgs.nixlore.dev> <352756.rc1894694631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352756#discussion_r1894708952
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -95,14 +96,28 @@ in
> [...]
>    sourceFilesWithDefaultPaths ? { },
> -  # Workaround #86349
> -  # should be removed when the issue is resolved
> -  vendorHash ? _defaultGoVendorArgs.vendorHash,
> -  deleteVendor ? _defaultGoVendorArgs.deleteVendor,
> -  proxyVendor ? _defaultGoVendorArgs.proxyVendor,
> +  # Placeholders for the obsolete workaround of #86349
> +  # TODO(@ShamrockLee): Remove after the Nixpkgs 25.05 branch-off.

> (I dropped the ball again...) Well, the branch-offs have happened

but it's still 2024. 2025-05 has yet to come.
