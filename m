From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 04:38:34 +0000
Message-ID: <317258.c2164357017@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2164357017
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually made most of those changes at first but didn't want to produce a huge diff. But if I have your OK for it then I'll move forward with those.
Also, it seems that aseprite's `skia` isn't in the binary cache, is it? If so, what'd be the best way to enable caching for it? Make it a separate package?
