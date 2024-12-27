From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dell-command-configure: fix missing include in wrapper
Date: Fri, 27 Dec 2024 23:05:48 +0000
Message-ID: <368471.c2564081770@nixpkgs.nixlore.dev>
In-Reply-To: <368471@nixpkgs.nixlore.dev>
References: <368471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368471#issuecomment-2564081770
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC update rearranged header internals so `unistd.h` isn't pulled in by `stdio.h` or `string.h`, I think? It only worked this long because of that coincidence, but it wasn't _technically_ correct until now.
