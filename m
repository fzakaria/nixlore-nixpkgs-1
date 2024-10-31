From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: post-stc-ng test fixes
Date: Thu, 31 Oct 2024 16:47:26 +0000
Message-ID: <340046.c2450351847@nixpkgs.nixlore.dev>
In-Reply-To: <340046@nixpkgs.nixlore.dev>
References: <340046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340046#issuecomment-2450351847
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might this be caused by https://github.com/NixOS/nix/issues/11503 ?  There is a minimal reproducer given (albeit it is so minimal it does not use filesets), and a less minimal reproducer (based on nixpkgs) is also stated in https://github.com/NixOS/nixpkgs/issues/334098 .
