From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-full: fix build on darwin in staging-next
Date: Sat, 24 Aug 2024 15:33:28 +0000
Message-ID: <337028.c2308432342@nixpkgs.nixlore.dev>
In-Reply-To: <337028@nixpkgs.nixlore.dev>
References: <337028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337028#issuecomment-2308432342
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems likely, but in a few weeks there’ll be no need to depend on or propagate frameworks at all and this will all go away, so it might not be worth spending your energy on.
