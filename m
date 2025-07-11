From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] code-cursor: with-extensions
Date: Fri, 11 Jul 2025 11:25:43 +0000
Message-ID: <424272.c3061897620@nixpkgs.nixlore.dev>
In-Reply-To: <424272@nixpkgs.nixlore.dev>
References: <424272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424272#issuecomment-3061897620
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why won't you make it a passthru instead, like `python3.withPackages` or `emacs.pkgs.withPackages`? Also hyphens aren't used outside of original (or normalized) package names
