From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: fix pypy39 removal
Date: Tue, 07 Jan 2025 20:46:18 +0000
Message-ID: <371901.c2576189825@nixpkgs.nixlore.dev>
In-Reply-To: <371901@nixpkgs.nixlore.dev>
References: <371901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371901#issuecomment-2576189825
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct fix is to pass a pkgs in L41 that does not allow aliases.
