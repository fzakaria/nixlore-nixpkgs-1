From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: add pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 15:36:04 +0000
Message-ID: <319573.c2166027719@nixpkgs.nixlore.dev>
In-Reply-To: <319573@nixpkgs.nixlore.dev>
References: <319573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319573#issuecomment-2166027719
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I lacked the spoons to jump into that conversation. I primarily created this PR because I felt that your approach was overcomplicating the idea. I wanted to try out this simpler approach and did the treewide change (albeit only for python-modules), to test its effect. By the time I had done that, it was working so well, that I just commited and pushed it.
