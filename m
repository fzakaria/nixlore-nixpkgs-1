From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] HDRMerge: unstable-2023-01-04 -> 0.5.0-unstable-2024-08-02, alglib: 4.02.0 -> 4.03.0
Date: Tue, 15 Oct 2024 04:58:52 +0000
Message-ID: <346318.rc1800457412@nixpkgs.nixlore.dev>
In-Reply-To: <346318.patch.0f89ae37df39@nixpkgs.nixlore.dev>
References: <346318@nixpkgs.nixlore.dev> <346318.patch.0f89ae37df39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346318#discussion_r1800457412
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdrmerge/default.nix b/pkgs/applications/graphics/hdrmerge/default.nix
> @@ -16,12 +16,12 @@
>  
>  mkDerivation rec {
>    pname = "hdrmerge";
> -  version = "unstable-2023-01-04";
> +  version = "unstable-2024-08-02";

It looks like there was previous releases before this one. With the latest being: https://github.com/jcelaya/hdrmerge/releases/tag/v0.5.0

The `version` should reflect this: `version = "0.5.0-unstable-2024-08-02";`
