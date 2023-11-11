From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: update pg_query to 4.2.3; fix build
Date: Sat, 11 Nov 2023 09:37:00 +0000
Message-ID: <266597.c1806765194@nixpkgs.nixlore.dev>
In-Reply-To: <266597@nixpkgs.nixlore.dev>
References: <266597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266597#issuecomment-1806765194
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I should at least loosen the constraints on the upstream Gemfile to allow the newer pg_query. I tried doing it locally yesterday but ran into issues because bundix was failing to properly handle multi-platform gems like google-protobuf. But I'll get that fixed up and released, then the Gemfile here can be updated properly from the upstream, ie. with bundler.
