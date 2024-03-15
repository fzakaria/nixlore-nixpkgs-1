From: "genevieve-me" <genevieve-me@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black (python) is broken due to missing grammars
Date: Fri, 15 Mar 2024 01:05:29 +0000
Message-ID: <288380.c1998720268@nixpkgs.nixlore.dev>
In-Reply-To: <288380@nixpkgs.nixlore.dev>
References: <288380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288380#issuecomment-1998720268
X-GitHub-Login: genevieve-me
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, this is an upstream bug. `rm -r ~/.cache/black/` resolved the issue, so it seems that somehow black stores corrupt files in there infrequently.
