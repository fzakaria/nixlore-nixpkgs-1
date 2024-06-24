From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Update note under `buildDotnetModule` to reflect actual behaviour
Date: Mon, 24 Jun 2024 20:51:43 +0000
Message-ID: <322184.rc1651596690@nixpkgs.nixlore.dev>
In-Reply-To: <322184.rc1651476434@nixpkgs.nixlore.dev>
References: <322184@nixpkgs.nixlore.dev> <322184.rc1651476434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322184#discussion_r1651596690
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md
> @@ -143,7 +143,7 @@ in buildDotnetModule rec {
>  
>    projectFile = "src/project.sln";
>    # File generated with `nix-build -A package.passthru.fetch-deps`.
> -  # To run fetch-deps when this file does not yet exist, set nugetDeps to null
> +  # To run fetch-deps when this file does not yet exist, set nugetDeps to `""` (the empty string)

more of a consistency thing, it's not markdown nor a doc-string, nor a command to run, so \`\` seems out of place here and could cause some confusion
