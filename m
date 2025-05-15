From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: accept posthog 4
Date: Thu, 15 May 2025 20:26:41 +0000
Message-ID: <407112.rc2091910232@nixpkgs.nixlore.dev>
In-Reply-To: <407112.rc2091908543@nixpkgs.nixlore.dev>
References: <407112@nixpkgs.nixlore.dev> <407112.rc2091908543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407112#discussion_r2091910232
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -19,15 +19,17 @@ python3.pkgs.buildPythonApplication rec {
>    };
>  
>    pythonRelaxDeps = [
> +    "posthog"
>      "textual"
>    ];
>  
>    nativeBuildInputs = with python3.pkgs; [

$BADWORD. Sorry.
