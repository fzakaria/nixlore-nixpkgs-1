From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-doctr[torch]: init at 0.7.0
Date: Mon, 20 Nov 2023 22:39:46 +0000
Message-ID: <268285.c1819918483@nixpkgs.nixlore.dev>
In-Reply-To: <268285@nixpkgs.nixlore.dev>
References: <268285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268285#issuecomment-1819918483
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a duplicate of #265735 ?

Note that #265735 handles pypdfium2 in a patch-free way.
After a long discussion with upstream (that is me), we resolved to the following instructions: https://github.com/pypdfium2-team/pypdfium2/#install-source-caller
