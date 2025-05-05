From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fmpy: init at 0.3.23
Date: Mon, 05 May 2025 15:26:02 +0000
Message-ID: <397658.rc2073665460@nixpkgs.nixlore.dev>
In-Reply-To: <397658.rc2066282991@nixpkgs.nixlore.dev>
References: <397658@nixpkgs.nixlore.dev> <397658.rc2066282991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397658#discussion_r2073665460
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +  runCommand,
> +  enableRemoting ? false,
> +}:
> +
> +let
> +  # From sundials, build only the CVODE solver. C.f.
> +  # src/native/build_cvode.py
> +  cvode =

Good idea
