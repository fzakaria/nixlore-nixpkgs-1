From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodemon: fix package meta
Date: Wed, 27 Nov 2024 15:50:24 +0000
Message-ID: <359572.rc1860901799@nixpkgs.nixlore.dev>
In-Reply-To: <359572.patch.8d33e4ff7d37@nixpkgs.nixlore.dev>
References: <359572@nixpkgs.nixlore.dev> <359572.patch.8d33e4ff7d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359572#discussion_r1860901799
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nodemon/package.nix b/pkgs/by-name/no/nodemon/package.nix
> @@ -23,9 +23,9 @@ buildNpmPackage rec {
>    passthru.updateScript = nix-update-script { };
>  
>    meta = {
> -    description = "Framework for converting Left-To-Right (LTR) Cascading Style Sheets(CSS) to Right-To-Left (RTL)";
> -    mainProgram = "rtlcss";
> -    homepage = "https://rtlcss.com";
> +    description = "Simple monitor script for use during development of a Node.js app.";

No need for the punctuation otherwise LGTM
```suggestion
    description = "Simple monitor script for use during development of a Node.js app";
```
