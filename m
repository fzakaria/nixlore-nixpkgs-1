From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: fix build issue introduced by texinfo 7.1 update
Date: Fri, 12 Jul 2024 18:32:26 +0000
Message-ID: <326249.c2226157327@nixpkgs.nixlore.dev>
In-Reply-To: <326249@nixpkgs.nixlore.dev>
References: <326249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326249#issuecomment-2226157327
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this branch fails to build for me on `aarch64-darwin` due to timeouts in `p11-kit` tests (`test-transport` and `test-transport3`).
I'll look into this on `x86_64-linux` and double check which commit broke the build refactor or update, if my workstation lets me, that is, and doesn't melt in the process… 😅
