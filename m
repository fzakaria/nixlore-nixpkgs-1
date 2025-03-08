From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gensim: get src from repo, unpin cython_0
Date: Sat, 08 Mar 2025 07:06:50 +0000
Message-ID: <353367.c2708084460@nixpkgs.nixlore.dev>
In-Reply-To: <353367@nixpkgs.nixlore.dev>
References: <353367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353367#issuecomment-2708084460
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be useful, I'm using https://github.com/piskvorky/gensim/pull/3596 with python3.11+numpy2 with lot of success, see: 
https://github.com/tvbeat/nixpkgs/commit/b577dd761654dccb37ae299c971bbba799f9cea2

I can confirm severe performance regression on python3.12, as mention in https://github.com/NixOS/nixpkgs/pull/352711
