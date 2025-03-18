From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets-unstable: 2024-12-02 -> 2025-03-12
Date: Tue, 18 Mar 2025 17:34:41 +0000
Message-ID: <390984.rc2001605794@nixpkgs.nixlore.dev>
In-Reply-To: <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
References: <390984@nixpkgs.nixlore.dev> <390984.patch.25b6ffb800c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390984#discussion_r2001605794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/builtin-plugins.nix b/pkgs/tools/audio/beets/builtin-plugins.nix
> @@ -10,6 +10,11 @@
>    ...
>  }:
>  {
> +  _typing = {
> +    testPaths = [ ];
> +    enable = false;

Maybe we can enable this depending on the beets derivation that triggers the evaluation of this file? It'd require another argument the file will accept..
