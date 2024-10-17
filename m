From: "fndov" <fndov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 01:33:09 +0000
Message-ID: <349169.rc1803990264@nixpkgs.nixlore.dev>
In-Reply-To: <349169.rc1803938892@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev> <349169.rc1803938892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169#discussion_r1803990264
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    if ! uname -a | grep "NixOS" > /dev/null; then
> +      echo "This package can only be installed on NixOS."
> +      exit 1
> +    fi

It's not designed for any system than NixOS, you can checkout the home page in the PR description
