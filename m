From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 18:04:36 +0000
Message-ID: <405607.rc2098581382@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098500030@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098500030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098581382
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpxsee/default.nix b/pkgs/applications/misc/gpxsee/default.nix
> @@ -18,13 +18,13 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "gpxsee";
> -  version = "13.40";
> +  version = "13.42";

*sigh* this happens when you do a `git rebase -i`  to squash or reword commits, and then forget to do a `git rebase upstream/master` afterwards. Fixed!
