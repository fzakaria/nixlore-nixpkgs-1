From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: 29.2 -> 29.3
Date: Mon, 25 Mar 2024 10:13:40 +0000
Message-ID: <298664.c2017652270@nixpkgs.nixlore.dev>
In-Reply-To: <298664@nixpkgs.nixlore.dev>
References: <298664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298664#issuecomment-2017652270
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs 28 on NixOS 23.11 probably also has these vulnerabilities.  To address that, we can either drop Emacs 28 and make Emacs 29 the default on NixOS 23.11 or patch Emacs 28.  The former option is easier to do but introduces breaking changes.  I personally prefer the former option because I think it is good to follow the upstream Emacs release modal, i.e., only maintaining one release version.

cc @ckiee @Atemu
