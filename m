From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oci-cli: install shell completion
Date: Tue, 05 Mar 2024 20:04:12 +0000
Message-ID: <292467.rc1513421609@nixpkgs.nixlore.dev>
In-Reply-To: <292467.patch.e33b7e1bad11@nixpkgs.nixlore.dev>
References: <292467@nixpkgs.nixlore.dev> <292467.patch.e33b7e1bad11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292467#discussion_r1513421609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/oci-cli/default.nix b/pkgs/tools/admin/oci-cli/default.nix
> @@ -73,6 +76,25 @@ buildPythonApplication rec {
> [...]
> +        autoload -U +X compinit && compinit
> +    fi
> +
> +    EOF
> +    cat src/oci_cli/bin/oci_autocomplete.sh >>oci.zsh
> +
> +    installShellCompletion \
> +      --name oci \

```suggestion
      --command oci \
```
