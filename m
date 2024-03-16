From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shell_gpt: 1.0.1 -> 1.4.0
Date: Sat, 16 Mar 2024 17:05:22 +0000
Message-ID: <296104.rc1527202142@nixpkgs.nixlore.dev>
In-Reply-To: <296104.rc1527201212@nixpkgs.nixlore.dev>
References: <296104@nixpkgs.nixlore.dev> <296104.rc1527201212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296104#discussion_r1527202142
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/instructor/default.nix b/pkgs/development/python-modules/instructor/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "instructor" ];
> +
> +  meta = with lib; {
> +    description = "Structured outputs for llm";
> +    homepage = "https://pypi.org/project/instructor/";
> +    license = licenses.mit;

 homepage = "https://github.com/jxnl/instructor";
 changelog = "https://github.com/jxnl/instructor/releases/tag/v${version}";

Also note the lack of trailing / on these URLs. It's a nixpkgs standard not flagged by linters.
