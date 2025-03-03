From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl: fix library paths that were preventing it from working
Date: Mon, 03 Mar 2025 12:35:05 +0000
Message-ID: <385418.rc1977446479@nixpkgs.nixlore.dev>
In-Reply-To: <385418.rc1976914816@nixpkgs.nixlore.dev>
References: <385418@nixpkgs.nixlore.dev> <385418.rc1976914816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385418#discussion_r1977446479
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
> @@ -3,20 +3,36 @@
>    lib,
>    virtualglLib,
>    virtualglLib_i686 ? null,
> +  makeWrapper,
> +  vulkan-loader,
> +  addDriverRunpath,
>  }:
> -

Done
