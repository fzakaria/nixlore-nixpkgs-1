From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nested let-in
Date: Fri, 09 Aug 2024 12:24:31 +0000
Message-ID: <333342.c2277828533@nixpkgs.nixlore.dev>
In-Reply-To: <333342@nixpkgs.nixlore.dev>
References: <333342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333342#issuecomment-2277828533
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done using `statix` with i think only `collapsible_let_in` enabled. It creates a bunch of erroneous cases that cause infinite recursion, so i had to cherry pick
