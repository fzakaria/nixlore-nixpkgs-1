From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Wed, 12 Jun 2024 19:38:27 +0000
Message-ID: <318548.rc1636987077@nixpkgs.nixlore.dev>
In-Reply-To: <318548.rc1636947555@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.rc1636947555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1636987077
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cli-ui/default.nix b/pkgs/development/python-modules/cli-ui/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pythonRelaxDepsHook
> +  ];
> +
> +  build-system = [
> +    poetry-core
> +  ];
> +
> +  dependencies = with python3Packages; [

Sorry ignore me, this comment was for the other file actually.
