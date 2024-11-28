From: "AJChapman" <AJChapman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.crewai: init at 0.80.0
Date: Thu, 28 Nov 2024 06:15:50 +0000
Message-ID: <359718.rc1861560839@nixpkgs.nixlore.dev>
In-Reply-To: <359718.rc1861554088@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev> <359718.rc1861554088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718#discussion_r1861560839
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/agentops/default.nix b/pkgs/development/python-modules/agentops/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      pyyaml
> +    ];
> +
> +    doCheck = true;
> +
> +    pythonImportsCheck = [ "agentops" ];
> +
> +    meta = with lib; {

I can change it, though it seems to be a very common idiom within the python packages at least.
