From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.langchain-openai: 0.3.6 -> 0.3.15
Date: Fri, 01 Nov 2024 22:08:58 +0000
Message-ID: <352859.c2452655663@nixpkgs.nixlore.dev>
In-Reply-To: <352859@nixpkgs.nixlore.dev>
References: <352859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352859#issuecomment-2452655663
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This turns out to be the wrong fix, see #352974 

PR #345326 tried to treat everything coming from the langchain and langgraph monorepos aas all having the same version number, but the langchain and langgraph releases don't work like that.

Fixing in #353002
