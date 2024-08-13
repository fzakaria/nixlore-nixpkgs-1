From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix merging of functions
Date: Tue, 13 Aug 2024 13:34:42 +0000
Message-ID: <334120.c2286270471@nixpkgs.nixlore.dev>
In-Reply-To: <334120@nixpkgs.nixlore.dev>
References: <334120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334120#issuecomment-2286270471
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation happenened while trying to merge 2 attrsets that add a toString__ attr. Will try to come up with a minimal reproducer.
