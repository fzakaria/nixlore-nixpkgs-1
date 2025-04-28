From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: init at 0.0.34
Date: Mon, 28 Apr 2025 09:01:08 +0000
Message-ID: <402453.rc2063231806@nixpkgs.nixlore.dev>
In-Reply-To: <402453.patch.090aa2849a8b@nixpkgs.nixlore.dev>
References: <402453@nixpkgs.nixlore.dev> <402453.patch.090aa2849a8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402453#discussion_r2063231806
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +        "TestBashTool_Run"
> +        "TestSourcegraphTool_Run"
> +        "TestLsTool_Run"
> +      ];
> +    in
> +    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = with lib; {

Could you remove `with lib;`
