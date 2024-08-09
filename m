From: "edmundmiller" <edmundmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Fri, 09 Aug 2024 03:18:49 +0000
Message-ID: <286496.rc1710632899@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1705862492@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1705862492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1710632899
X-GitHub-Login: edmundmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-core/package.nix b/pkgs/by-name/nf/nf-core/package.nix
> @@ -0,0 +1,4 @@
> +{ python3Packages }:
> +
> +with python3Packages;

There's quite a few packages that use the `with python3Packages` FYI. 

Removed it here, just in case you were feeling inspired and wanted to make a PR to fix them 😉
