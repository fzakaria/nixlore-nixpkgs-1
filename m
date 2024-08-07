From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Wed, 07 Aug 2024 08:35:24 +0000
Message-ID: <286496.rc1706611653@nixpkgs.nixlore.dev>
In-Reply-To: <286496.rc1704177595@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.rc1704177595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1706611653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nf-core/default.nix b/pkgs/by-name/nf/nf-core/default.nix

> Actually, I'm fine either way, but I suggest following the documentation to avoid bikeshedding. If you have a good enough reason, I think `pkgs/by-name` is fine, and the documentation can be updated.

My good enough reason in favor of `pkgs/by-name` is the fact you don't edit the way too large `all-packages.nix` file. Could you quote the documentation you are referring to?
