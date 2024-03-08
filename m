From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Fri, 08 Mar 2024 07:35:03 +0000
Message-ID: <267890.rc1517332597@nixpkgs.nixlore.dev>
In-Reply-To: <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev> <267890.patch.3d1f0b5af0a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#discussion_r1517332597
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -32,22 +32,22 @@
> [...]
> +  fusionBuild = "23298085";
> +  unlockerVersion = "3.0.5";
>  
>    # macOS - ISOs
>    darwinIsoSrc = fetchurl {
>      url = "https://softwareupdate.vmware.com/cds/vmw-desktop/fusion/${fusionVersion}/${fusionBuild}/universal/core/com.vmware.fusion.zip.tar";
> -    sha256 = "sha256-8IaEQn1+e+WtjRX9Aopbi6tVTNt9RVyGrpaARtVH6j0=";
> +    sha256 = "sha256-bn6hoicby2YVj1pZTBzBhabNhKefzVQTm5vIrdTO2K4=";

```suggestion
    hash = "sha256-bn6hoicby2YVj1pZTBzBhabNhKefzVQTm5vIrdTO2K4=";
```
