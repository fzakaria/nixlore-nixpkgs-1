From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitcoin and bitcoin-knots (gpg) verification
Date: Fri, 05 Sep 2025 13:16:38 +0000
Message-ID: <425555.c3258325000@nixpkgs.nixlore.dev>
In-Reply-To: <425555@nixpkgs.nixlore.dev>
References: <425555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425555#issuecomment-3258325000
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should add

    echo Checking ${checksums} for bitcoin-${finalAttrs.version}.tar.gz

above the `grep`?
