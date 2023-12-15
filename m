From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-plugins: apply patch "Fix aarch64 msmatrix code"
Date: Fri, 15 Dec 2023 18:16:52 +0000
Message-ID: <274504.rc1428329663@nixpkgs.nixlore.dev>
In-Reply-To: <274504.patch.dce16aef1dd2@nixpkgs.nixlore.dev>
References: <274504@nixpkgs.nixlore.dev> <274504.patch.dce16aef1dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274504#discussion_r1428329663
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/lsp-plugins/default.nix b/pkgs/applications/audio/lsp-plugins/default.nix
> @@ -11,6 +11,14 @@ stdenv.mkDerivation rec {
>      url = "https://github.com/sadko4u/${pname}/releases/download/${version}/${pname}-src-${version}.tar.gz";

This is a different URL to where the patch comes from.  Is that expected?  Should we switch one or the other?
