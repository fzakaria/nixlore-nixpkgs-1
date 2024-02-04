From: "tirimia" <tirimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-gate: fix missing and outdated requirements
Date: Sun, 04 Feb 2024 18:07:23 +0000
Message-ID: <286178.rc1477415331@nixpkgs.nixlore.dev>
In-Reply-To: <286178.rc1477165508@nixpkgs.nixlore.dev>
References: <286178@nixpkgs.nixlore.dev> <286178.rc1477165508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286178#discussion_r1477415331
X-GitHub-Login: tirimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-gate/package.nix b/pkgs/by-name/aw/aws-gate/package.nix
> @@ -23,6 +23,7 @@ python3Packages.buildPythonApplication rec {
>  
>    postPatch = ''
>      rm aws_gate/bootstrap.py tests/unit/test_bootstrap.py
> +    echo > requirements/requirements.txt

Makes sense that there would already be a tool for this 😅 
Thank you for the suggestion, added.
