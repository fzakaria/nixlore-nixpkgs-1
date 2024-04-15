From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sarif-tools: init at 2.0.0
Date: Mon, 15 Apr 2024 21:22:54 +0000
Message-ID: <283208.rc1566454780@nixpkgs.nixlore.dev>
In-Reply-To: <283208.rc1564949322@nixpkgs.nixlore.dev>
References: <283208@nixpkgs.nixlore.dev> <283208.rc1564949322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283208#discussion_r1566454780
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sarif-tools/default.nix b/pkgs/development/python-modules/sarif-tools/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "test_version"
> +  ];
> +
> +  pythonImportsCheck = [
> +    "sarif"
> +  ];
> +
> +  meta = with lib; {

:+1:
