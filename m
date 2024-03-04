From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Mon, 04 Mar 2024 16:03:44 +0000
Message-ID: <293107.rc1511404070@nixpkgs.nixlore.dev>
In-Reply-To: <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.patch.982c5169b41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1511404070
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "scalene" ];
> +
> +  meta = with lib; {
> +    description = "Scalene: A high-resolution, low-overhead CPU, GPU, and memory profiler for Python with AI-powered optimization suggestions";
> +    homepage = "https://pypi.org/project/scalene/1.5.35/";
> +    changelog = "https://github.com/plasma-umass/scalene/releases";

When possible include the relevant ref e.g. "https://github.com/plasma-umass/scalene/releases/v${version}" (presumably to help automated tooling)
