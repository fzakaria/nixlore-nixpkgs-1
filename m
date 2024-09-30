From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: 2.0.0 -> 2.0.0-unstable-2024-09-29
Date: Mon, 30 Sep 2024 14:31:01 +0000
Message-ID: <283813.c2383378560@nixpkgs.nixlore.dev>
In-Reply-To: <283813@nixpkgs.nixlore.dev>
References: <283813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283813#issuecomment-2383378560
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just out of curiosity, what have you noticed? 

I'm not sure which version I was on (it was the `developement` branch version sometime this past month), but there was a noticeable performance regression on scrolling (the document would not be loaded after scrolling, and would take time to load after being brought into view, which significantly disrupted the reading experience for me). My guess is that this was an intentional memory saving or efficiency change which was either being tested, or needed some polish. YMMV

> I can do this after the merge conflict is resolved.

Appreciated.
