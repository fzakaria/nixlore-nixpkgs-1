From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sat, 24 Feb 2024 12:18:01 +0000
Message-ID: <291017.c1962346064@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#issuecomment-1962346064
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emacs build system is too temperamental and capricious. 
I remember very well when it does not compile with this or that option even when it is explicitly required (because a dependency for that option was not found, and it does not warn the lack of that dependency as expected).
