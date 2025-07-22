From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmware-horizon-client: 2406 -> 2503, rename to omnissa-horizon-client
Date: Tue, 22 Jul 2025 05:39:36 +0000
Message-ID: <401532.rc2221253233@nixpkgs.nixlore.dev>
In-Reply-To: <401532.rc2219251199@nixpkgs.nixlore.dev>
References: <401532@nixpkgs.nixlore.dev> <401532.rc2219251199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401532#discussion_r2221253233
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
> @@ -116,6 +115,22 @@ let
>            xorg.libXtst
>            zlib
>  
> +          # c.f. https://github.com/NixOS/nixpkgs/pull/418543

Yes I'm not too fond of this either... My hope is that Omnissa will release a new version that is compatible with the latest libxml2 _eventually_ and we can get rid of that ...
