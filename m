From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wfuzz error - no module named 'imp'
Date: Sun, 14 Jul 2024 21:55:37 +0000
Message-ID: <326902.c2227494230@nixpkgs.nixlore.dev>
In-Reply-To: <326902@nixpkgs.nixlore.dev>
References: <326902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326902#issuecomment-2227494230
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is PR upstream that supposedly fixes compatibility with python 3.12 (removed imp module):
https://github.com/xmendez/wfuzz/pull/365
so it may be as simple as getting that patch into nixpkgs
