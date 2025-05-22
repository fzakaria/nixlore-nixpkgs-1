From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Thu, 22 May 2025 07:33:40 +0000
Message-ID: <390476.c2900205617@nixpkgs.nixlore.dev>
In-Reply-To: <390476@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#issuecomment-2900205617
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it's okay if I finish with prusaslicer update, and then mark super-slicer as broken?

If superslicer is currently broken and not viable to fix, then yes, marking it as broken is good. Updating prusa slicer can then just happen, doesn't really break super slicer any further.

If the prusa slicer update is what is breaking super slicer, you can still do that update and mark super slicer broken, we just can't backport that to 25.05 yet.
