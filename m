From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailman: fix for Python 3.13
Date: Sat, 21 Jun 2025 09:38:58 +0000
Message-ID: <418664.rc2159991127@nixpkgs.nixlore.dev>
In-Reply-To: <418664.rc2159982594@nixpkgs.nixlore.dev>
References: <418664@nixpkgs.nixlore.dev> <418664.rc2159982594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418664#discussion_r2159991127
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/package.nix b/pkgs/servers/mail/mailman/package.nix
> @@ -59,6 +60,10 @@ buildPythonPackage rec {
>        url = "https://gitlab.com/mailman/mailman/-/commit/9613154f3c04fa2383fbf017031ef263c291418d.patch";
>        sha256 = "0vyw87s857vfxbf7kihwb6w094xyxmxbi1bpdqi3ybjamjycp55r";
>      })
> +    (fetchpatch {

Once again, I think it's obvious if a patch needs to be removed at the next bump, because it won't apply.  I can add a name though.  I didn't because none of the other patches in this file do.
