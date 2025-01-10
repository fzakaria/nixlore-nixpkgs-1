From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pycrdt: 0.10.9 -> 0.12.8
Date: Fri, 10 Jan 2025 07:41:16 +0000
Message-ID: <370369.rc1909946479@nixpkgs.nixlore.dev>
In-Reply-To: <370369.rc1909913879@nixpkgs.nixlore.dev>
References: <370369@nixpkgs.nixlore.dev> <370369.rc1909913879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370369#discussion_r1909946479
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
> @@ -26,18 +26,22 @@
> [...]
> +    hash = "sha256-VK4nSsxF/FbCnyS1RM/JHCPS0Omj4rvdwjzLNDq2hjk=";
>    };
>  
>    build-system = [ hatchling ];
>  
> +  pythonRelaxDeps = [
> +    "pycrdt"
> +  ];

Yes I agree. This is why this PR has stalled: `jupyter-*` packages have not been updated to require the latest `pycrdt`. Let's just hold it for now.
