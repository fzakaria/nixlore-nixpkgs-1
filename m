From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: don't set -march for overridden target
Date: Tue, 27 Feb 2024 19:11:11 +0000
Message-ID: <291901.c1967419126@nixpkgs.nixlore.dev>
In-Reply-To: <291901@nixpkgs.nixlore.dev>
References: <291901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291901#issuecomment-1967419126
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue seems similar (user-specified `-march` in gcc is troublesome)
 https://github.com/NixOS/nixpkgs/issues/290621
 Perhaps this change should not be limited to clang only (if possible)
