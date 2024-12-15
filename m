From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rootfs-builder` omits `/usr/lib/gcc` directory from FHSEnv
Date: Sun, 15 Dec 2024 13:52:33 +0000
Message-ID: <365267.c2543882706@nixpkgs.nixlore.dev>
In-Reply-To: <365267@nixpkgs.nixlore.dev>
References: <365267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365267#issuecomment-2543882706
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of course, a minute after posting I figure out that `libgcc` is really just `gcc.libgcc` (with `libgcc` being an output), which is why it does not default to `.out`.

Still, it seems like there is a behavior change to be documented here.
