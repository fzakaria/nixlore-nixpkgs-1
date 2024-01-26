From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Fri, 26 Jan 2024 00:20:11 +0000
Message-ID: <282912.c1911210102@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1911210102
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm. All nix's levels of indirection make debugging this harder.

pytest-django is getting a permission error trying to bind a socket.

I'm not sure what behavior would have changed here between django 4 and 5.
