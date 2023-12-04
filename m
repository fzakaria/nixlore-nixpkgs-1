From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.reuse: make a python library
Date: Mon, 04 Dec 2023 17:30:53 +0000
Message-ID: <267527.r1763013089@nixpkgs.nixlore.dev>
In-Reply-To: <267527@nixpkgs.nixlore.dev>
References: <267527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267527#pullrequestreview-1763013089
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, can you please also add `pythonImportsCheck = [ "reuse" ];`? I haven't tested this but it should work.
