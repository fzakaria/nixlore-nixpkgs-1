From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Thu, 14 Mar 2024 01:38:19 +0000
Message-ID: <293107.rc1524099139@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1513745893@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1513745893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1524099139
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rich
> +  ];
> +
> +  pythonImportsCheck = [ "scalene" ];
> +
> +  meta = with lib; {
> +    description = "Scalene: A high-resolution, low-overhead CPU, GPU, and memory profiler for Python with AI-powered optimization suggestions";
> +    homepage = "https://pypi.org/project/scalene/1.5.35";

Nevermind, I'll post the specific link to the changelist and the general link here
