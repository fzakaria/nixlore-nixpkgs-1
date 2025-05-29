From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxKernel.packages.vmware: fix build for 6.15
Date: Thu, 29 May 2025 11:06:38 +0000
Message-ID: <411885.rc2113725633@nixpkgs.nixlore.dev>
In-Reply-To: <411885.rc2113706688@nixpkgs.nixlore.dev>
References: <411885@nixpkgs.nixlore.dev> <411885.rc2113706688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411885#discussion_r2113725633
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/vmware/default.nix b/pkgs/os-specific/linux/vmware/default.nix
> @@ -14,8 +15,8 @@ stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "philipl";
>      repo = "vmware-host-modules";
> -    tag = "w17.6.3";
> -    hash = "sha256-n9aLpHcO7m51eRtcWWBfTpze0JIWvne+UcYACoA5afc=";
> +    rev = "workstation-17.6.3";

I can point this to my repo and create a tag there until my PR is merged.
