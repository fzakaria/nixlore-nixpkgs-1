From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wol: fix build with GCC 14
Date: Wed, 25 Dec 2024 11:11:24 +0000
Message-ID: <368069.c2561841837@nixpkgs.nixlore.dev>
In-Reply-To: <368069@nixpkgs.nixlore.dev>
References: <368069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368069#issuecomment-2561841837
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paparodeo Ty. Applied.

(I do wonder if what is more sensible, replacing return by exit (since it's the exit that errors), or including stdlib.h (because not doing that also gives a warning for malloc). But that's really a question for someone maintaining wol, for distros either is good enough.)
