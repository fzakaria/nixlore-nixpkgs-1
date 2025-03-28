From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Fri, 28 Mar 2025 17:42:59 +0000
Message-ID: <383451.rc2019087801@nixpkgs.nixlore.dev>
In-Reply-To: <383451.patch.795f16021c13@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.patch.795f16021c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019087801
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  nativeBuildInputs = with python3Packages; [
> +    bubblewrap
> +    pdm-pep517
> +    setuptools-scm
> +  ];
> +
> +  doCheck = false;

Please indicate the reason for not running the test. Here I suppose that it is `# No tests in the pypi archive`
