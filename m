From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cacert: 3.113 -> 3.113.1
Date: Fri, 04 Jul 2025 05:32:04 +0000
Message-ID: <422259.rc2184453961@nixpkgs.nixlore.dev>
In-Reply-To: <422259.patch.aba24327d424@nixpkgs.nixlore.dev>
References: <422259@nixpkgs.nixlore.dev> <422259.patch.aba24327d424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422259#discussion_r2184453961
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cacert/package.nix b/pkgs/by-name/ca/cacert/package.nix
> @@ -23,7 +23,7 @@ let
>      lib.concatStringsSep "\n\n" extraCertificateStrings
>    );
>  
> -  srcVersion = "3.113";
> +  srcVersion = "3.113.1";

No corresponding hash update?
