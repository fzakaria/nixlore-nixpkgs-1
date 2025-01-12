From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Sun, 12 Jan 2025 19:08:43 +0000
Message-ID: <371260.c2585882667@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2585882667
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks good. One more check (a trick I just looked up):
`git log master..cursor-add-platforms`

This shows only the changes on your branch.

I'm assuming that this part is your branch:
```sh
commit aaa1625d3ce3c0b9f973693b207a11128e78f63a (HEAD -> cursor-add-platforms, origin/cursor-add-platforms)
Author: aspauldingcode <aspauldingcode@gmail.com>
Date:   Tue Jan 7 14:34:45 2025 -0800

    formatted, removed with lib

commit 14b5340c91a129c6ac436eda6f8a21125b688bdf
Author: aspauldingcode <aspauldingcode@gmail.com>
Date:   Tue Jan 7 14:26:26 2025 -0800

    add aspauldingcode to contributors list

commit bfc3d5c74825e839497f7948509fbb533c8959d6
Merge: d95d8ffb9ac2 1944a966101b
Author: Alex S. <aspauldingcode@gmail.com>
Date:   Sun Jan 5 18:39:51 2025 -0800

    Merge branch 'NixOS:master' into cursor-add-platforms
```
Can you run `git log master..cursor-add-platforms` for me to check the contents of your branch? It looks like you may have gotten `master` mixed into your branch.

(I'm trying to get us back to a place where you can combine the commits into two: adding yourself to the maintainers and the cursor-specific changes)
