From: "FPtje" <FPtje@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium-codecs-ffmpeg-extra 111306 -> 114023
Date: Mon, 11 Mar 2024 17:07:24 +0000
Message-ID: <295003.r1928480152@nixpkgs.nixlore.dev>
In-Reply-To: <295003@nixpkgs.nixlore.dev>
References: <295003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295003#pullrequestreview-1928480152
X-GitHub-Login: FPtje
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the update! I hadn't noticed things were broken myself.

Review: 

- [x] package name fits guidelines
  - Unchanged 
- [x] package version fits guidelines
- [x] package builds on x86-64-linux
- [x] executables tested on ARCHITECTURE
  - No executables, just one `.so` file. Verified that this looks normal with `file` and `ldd`
- [x] all depending packages build
  - Running `nixpkgs-review` states that the yandex browser cannot be built, but the error is that the `.deb` cannot be found. Definitely unrelated to this PR :+1: 
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
  - No patches are present
- [x] patches that are remotely available are fetched rather than vendored

Reviewed-by: FPtje <FPtje@users.noreply.github.com>
