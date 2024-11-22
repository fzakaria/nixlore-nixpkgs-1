From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.monai-label: init at 0.8.4
Date: Fri, 22 Nov 2024 17:28:30 +0000
Message-ID: <352534.rc1854354168@nixpkgs.nixlore.dev>
In-Reply-To: <352534.rc1853647395@nixpkgs.nixlore.dev>
References: <352534@nixpkgs.nixlore.dev> <352534.rc1853647395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352534#discussion_r1854354168
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monai-label/default.nix b/pkgs/development/python-modules/monai-label/default.nix
> @@ -0,0 +1,180 @@
> [...]
> +    "tests/unit/deepedit/test_planner.py"
> +    "tests/unit/endpoints"
> +    "tests/unit/test_main.py" # also some sort of plugin issue
> +    "tests/unit/utils/test_sessions.py"
> +  ];
> +
> +  meta = {
> +    description = "A tool/framework for labeling and deep learning in medical imaging";

Done.
