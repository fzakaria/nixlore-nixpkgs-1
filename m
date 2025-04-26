From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: make foundationdb support optional
Date: Sat, 26 Apr 2025 20:48:30 +0000
Message-ID: <402080.rc2061606722@nixpkgs.nixlore.dev>
In-Reply-To: <402080.rc2061605472@nixpkgs.nixlore.dev>
References: <402080@nixpkgs.nixlore.dev> <402080.rc2061605472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402080#discussion_r2061606722
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/package.nix b/pkgs/by-name/st/stalwart-mail/package.nix
> @@ -15,6 +15,7 @@
>    nixosTests,
>    rocksdb,
>    callPackage,
> +  withFoundationdb ? false,

Currently, foundationdb is only added to the nix closure, but the cargo feature isn't enabled. I would consider this a breaking change, but I can add a changelog entry is you insist.
