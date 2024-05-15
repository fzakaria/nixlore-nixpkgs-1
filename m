From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix build
Date: Wed, 15 May 2024 11:44:48 +0000
Message-ID: <311819.c2112311483@nixpkgs.nixlore.dev>
In-Reply-To: <311819@nixpkgs.nixlore.dev>
References: <311819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311819#issuecomment-2112311483
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was only in noXlibs, right? Commit message definitely needs to reflect that.

How it would be? I am not a Wayland expert. I found the build failure, found the reason (missing font for graphviz to generate the documentation images comparing x11 and wayland), fixed and tested locally.
