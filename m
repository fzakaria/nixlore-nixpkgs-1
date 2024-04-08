From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pwndbg: 2022.12.19 -> 2024.02.14
Date: Mon, 08 Apr 2024 07:49:50 +0000
Message-ID: <302057.rc1555373636@nixpkgs.nixlore.dev>
In-Reply-To: <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
References: <302057@nixpkgs.nixlore.dev> <302057.patch.d06a34e95d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302057#discussion_r1555373636
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    hash = "sha256-/pDo2J5EtpWWCurD7H34AlTlQi7WziIRRxHxGm3K2yk=";
> +  };
> +
> +  nativeBuildInputs = [ poetry-core pythonRelaxDepsHook ];
> +  pythonRelaxDeps = true;
> +
> +  patches = [
> +    ./0001-disable-architectures-requiring-capstone-5.patch

capstone5 is on master, patch is not needed :)
