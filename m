From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 17:18:45 +0000
Message-ID: <317258.c2166374981@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2166374981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've noticed Skia has only 8 commits ahead of upstream. It's possible to attempt to use upstream Skia and apply these 8 patches over it. I haven't looked into it. But this can unify Skia if it works.

Indeed, looking at this: https://github.com/google/skia/compare/main...aseprite:skia:aseprite-m102
The actual code changes are very small
