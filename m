From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.finetuning-scheduler: init at 2.3.3
Date: Mon, 15 Jul 2024 02:02:01 +0000
Message-ID: <318695.rc1677259326@nixpkgs.nixlore.dev>
In-Reply-To: <318695.rc1677256099@nixpkgs.nixlore.dev>
References: <318695@nixpkgs.nixlore.dev> <318695.rc1677256099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318695#discussion_r1677259326
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    hash = "sha256-Nci+NcfcaZV3NH3MTCyr8PwPdDykJTdq8+CmtngWdiM=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [

Done, sorry.
