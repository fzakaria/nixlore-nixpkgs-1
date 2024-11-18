From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima: fix cross
Date: Mon, 18 Nov 2024 08:29:27 +0000
Message-ID: <356548.c2482262230@nixpkgs.nixlore.dev>
In-Reply-To: <356548@nixpkgs.nixlore.dev>
References: <356548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356548#issuecomment-2482262230
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emillazy Thanks for merging. Until there is an official policy on how to best resolve shell completions in cross (e.g. emulator vs re-using the output of `buildPackages.<pkg>`) I usually choose the simplest solution to fix the build on packages that I don't actively use myself.
