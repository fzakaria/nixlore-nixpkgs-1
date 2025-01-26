From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiqc: init at 1.26
Date: Sun, 26 Jan 2025 21:24:09 +0000
Message-ID: <372510.rc1929875316@nixpkgs.nixlore.dev>
In-Reply-To: <372510.rc1929870227@nixpkgs.nixlore.dev>
References: <372510@nixpkgs.nixlore.dev> <372510.rc1929870227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372510#discussion_r1929875316
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    chmod -R u+w ../test-data
> +    ln -s ../test-data .
> +    export PATH=$out/bin:$PATH
> +  '';
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest
> +    pytest-cov

Thanks for the super quick review. I could not find this package in the code base :/
