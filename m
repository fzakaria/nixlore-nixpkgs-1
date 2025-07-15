From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invoiceplane: Fix cross-compilation
Date: Tue, 15 Jul 2025 19:11:54 +0000
Message-ID: <424698.c3075151004@nixpkgs.nixlore.dev>
In-Reply-To: <424698@nixpkgs.nixlore.dev>
References: <424698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424698#issuecomment-3075151004
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately no idea how get it smaller. Changing the node dependency from node-sass to sass requires a lot of changes to the yarn.lock.
An upstream pull request would target a yarn.lock from the master branch which is already quite different
