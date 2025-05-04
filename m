From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: init at 0.0.34
Date: Sun, 04 May 2025 11:11:06 +0000
Message-ID: <402453.rc2072587953@nixpkgs.nixlore.dev>
In-Reply-To: <402453.rc2072541582@nixpkgs.nixlore.dev>
References: <402453@nixpkgs.nixlore.dev> <402453.rc2072541582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402453#discussion_r2072587953
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +        "TestSourcegraphTool_Run"
> +        "TestLsTool_Run"
> +      ];
> +    in
> +    [ "-skip=^${lib.concatStringsSep "$|^" skippedTests}$" ];
> +
> +  meta = {
> +    description = "A powerful terminal-based AI assistant for developers, providing intelligent coding assistance directly in your terminal.";

In nixpkgs, package descriptions are expected not to start with definite (“The”) or indefinite (“A”/“An”) article. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
