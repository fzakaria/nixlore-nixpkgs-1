From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 09:59:31 +0000
Message-ID: <418255.rc2235666085@nixpkgs.nixlore.dev>
In-Reply-To: <418255@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2235666085
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libeconf/package.nix b/pkgs/by-name/li/libeconf/package.nix
> @@ -0,0 +1,40 @@
> +{

Can we build `linux-pam` with `econf` support disabled instead of introducing this package?  We don't use `econf` anywhere else in nixpkgs as the NixOS module system kind of makes it an unnecessary abstraction as the module system already implements config merging.  I'd avoid introducing it if there's no clear need.
