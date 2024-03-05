From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: install shell completion
Date: Tue, 05 Mar 2024 20:03:43 +0000
Message-ID: <292467.rc1513421179@nixpkgs.nixlore.dev>
In-Reply-To: <292467.patch.e33b7e1bad11@nixpkgs.nixlore.dev>
References: <292467@nixpkgs.nixlore.dev> <292467.patch.e33b7e1bad11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292467#discussion_r1513421179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -73,6 +76,25 @@ buildPythonApplication rec {
>        --replace "oci==2.78.0" "oci"
>    '';
> 
> +  postInstall = ''
> +    # Similar to the gcloud CLI
> +    cat >oci.zsh <<EOF
> +    #compdef oci

Isn't this line unused?
