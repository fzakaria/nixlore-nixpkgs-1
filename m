From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] py7zr: init at 0.22.0
Date: Mon, 23 Dec 2024 07:03:10 +0000
Message-ID: <365111.rc1895333569@nixpkgs.nixlore.dev>
In-Reply-To: <365111.rc1895201519@nixpkgs.nixlore.dev>
References: <365111@nixpkgs.nixlore.dev> <365111.rc1895201519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365111#discussion_r1895333569
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-MniCe4A88Aah3yUfPhM3TH0m23eeWjMynMEXibgEvC0=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    setuptools-scm
> +  ];
> +

Switched to using the upstream GH and Codeberg repos.
