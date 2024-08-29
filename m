From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Thu, 29 Aug 2024 06:56:21 +0000
Message-ID: <336638.rc1735667674@nixpkgs.nixlore.dev>
In-Reply-To: <336638.rc1735631393@nixpkgs.nixlore.dev>
References: <336638@nixpkgs.nixlore.dev> <336638.rc1735631393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336638#discussion_r1735667674
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,130 @@
> +{
> +  pkgs,

This should have been caught by the nixf-tidy CI check.  Hmm, why does that check not run for this PR?

Any ideas? @Aleksanaa
