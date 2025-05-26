From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests: handleTest -> runTest, batch 1
Date: Mon, 26 May 2025 13:29:33 +0000
Message-ID: <410569.c2909767887@nixpkgs.nixlore.dev>
In-Reply-To: <410569@nixpkgs.nixlore.dev>
References: <410569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410569#issuecomment-2909767887
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, a new CI check `keep-sorted` was [introduced][1] recently.  We can use it for `all-tests.nix`.

[1]: https://github.com/NixOS/nixpkgs/pull/391087
