From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: Fix cross for most versions
Date: Sat, 23 Nov 2024 17:21:29 +0000
Message-ID: <353952.c2495547262@nixpkgs.nixlore.dev>
In-Reply-To: <353952@nixpkgs.nixlore.dev>
References: <353952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353952#issuecomment-2495547262
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it looks like this broke the regular build of jdk8 (on x86-64_linux) too
> 
> ```
> zip I/O error: No such file or directory
> zip error: Could not create output file (was replacing the original zip file)
> make[2]: *** [CreateJars.gmk:659: /build/source/build/linux-x86_64-normal-server-release/images/src.zip] Error 1
> ```

This commit is only in `staging`
Cherry-picking this commit to `master` and building `jdk8` works (x86_64-linux).
