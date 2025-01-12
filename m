From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Sun, 12 Jan 2025 08:56:22 +0000
Message-ID: <371260.c2585648023@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2585648023
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you run this and let me know what you see?
>
> ```shell
> git switch cursor-add-platforms
> git log -n 8
> ```
```
  ~/nixpkgs  ⎇ cursor-add-platforms ≡  zsh  git switch cursor-add-platforms
Already on 'cursor-add-platforms'
Your branch is up to date with 'origin/cursor-add-platforms'.
   ~/nixpkgs  ⎇ cursor-add-platforms ≡  zsh  git log -n 8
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

commit 1944a966101bd15e055bf2d04378b96d0ed9f2bf
Merge: ecd810c4cc90 2567fe09866a
Author: Wael Nasreddine <wael.nasreddine@gmail.com>
Date:   Sun Jan 5 18:19:25 2025 -0800

    build-bazel-package: added rm of extra local folders for toolchain configuration in latest bazel versions. (#370242)

commit ecd810c4cc90890229ef353a12fb384c47ee75c3
Merge: c14d641d9d72 4e5ba7e99710
Author: David McFarland <corngood@gmail.com>
Date:   Sun Jan 5 21:06:05 2025 -0400

    dotnet: improve language coverage of passthru.tests for dotnet sdks (#370789)

commit c14d641d9d72fe00ce1f85bffb090268920b9ab6
Merge: 8691f7f4e689 b412d42add9d
Author: Ryan Hendrickson <ryan.hendrickson@alum.mit.edu>
Date:   Sun Jan 5 19:52:10 2025 -0500

    yakut: fix dependencies (#287779)

commit 8691f7f4e689ff0689e85f433db7af75060f1fc5
Merge: 4a1315c9e01a d059c2208db9
Author: Peder Bergebakken Sundt <pbsds@hotmail.com>
Date:   Mon Jan 6 01:51:52 2025 +0100

    lightburn: 1.6.04 -> 1.7.04 (#370314)

commit 4a1315c9e01a9ade21311e62115293b3edb02a73
Merge: 5a58822a1843 adf1393ce30d
Author: Ryan Hendrickson <ryan.hendrickson@alum.mit.edu>
Date:   Sun Jan 5 19:46:33 2025 -0500

    libvisio: 0.1.7 -> 0.1.8 (#351035)
(END)
```
