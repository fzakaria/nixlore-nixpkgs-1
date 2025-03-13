From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rescript-language-server: init at 1.62.0
Date: Thu, 13 Mar 2025 07:25:18 +0000
Message-ID: <379703.rc1992928324@nixpkgs.nixlore.dev>
In-Reply-To: <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
References: <379703@nixpkgs.nixlore.dev> <379703.patch.246146fb401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379703#discussion_r1992928324
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix b/pkgs/applications/editors/vscode/extensions/chenglou92.rescript-vscode/rescript-editor-analysis.nix
> @@ -1,38 +1,28 @@
>  {
>    lib,
> -  stdenv,
>    fetchFromGitHub,
> -  ocaml,
>    ocamlPackages,
> -  dune_3,
>    version,

I would suggest to remove the version parameter, or replace it with version and hash. Otherwise it is impossible to use correctly. I can take care of it after this PR.
