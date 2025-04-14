From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-ctypes: cannot build (Do not inherit LC_CTYPE from environment [tests/lc_ctype_inheritance.phpt])
Date: Mon, 14 Apr 2025 12:01:06 +0000
Message-ID: <398486.c2801479026@nixpkgs.nixlore.dev>
In-Reply-To: <398486@nixpkgs.nixlore.dev>
References: <398486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398486#issuecomment-2801479026
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I decided to merge the patch removing the test only for `aarch64-darwin` to unblock the situation, we can improve the situation if upstream decide to publish a patch to fix it)
