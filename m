From: "teknolog1k" <teknolog1k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: 2.7.4 -> 2.8.0
Date: Sun, 11 Aug 2024 23:57:29 +0000
Message-ID: <325590.c2282932344@nixpkgs.nixlore.dev>
In-Reply-To: <325590@nixpkgs.nixlore.dev>
References: <325590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325590#issuecomment-2282932344
X-GitHub-Login: teknolog1k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related to [this](https://github.com/prusa3d/PrusaSlicer/releases/tag/version_2.8.0)?

I don't think so, given that people are even experiencing this issue on windows.

> I don't see webkit being added as a dependency anywhere in here.

That's my bad, but I tried all three versions of ```webkitgtk``` that are available on nixpkgs, and none of them changed the outcome. 

There's an invisible "Connection Failed" message, (see my comment on [PrusaSlicer Issue 12969](https://github.com/prusa3d/PrusaSlicer/issues/12969)) but that's all.
