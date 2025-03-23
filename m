From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia-sq: 1.1.0 -> 1.3.0
Date: Sun, 23 Mar 2025 16:00:04 +0000
Message-ID: <392424.rc2009152556@nixpkgs.nixlore.dev>
In-Reply-To: <392424.rc2009151989@nixpkgs.nixlore.dev>
References: <392424@nixpkgs.nixlore.dev> <392424.rc2009151989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392424#discussion_r2009152556
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -10,22 +10,23 @@
>    capnproto,
>    installShellFiles,
>    openssl,
> +  cacert,
>    sqlite,
>  }:
>  
>  rustPlatform.buildRustPackage rec {

I don't have confidence in when the best timing of these migrations is. Personally, I want to focus on fixing the build error in this PR.
