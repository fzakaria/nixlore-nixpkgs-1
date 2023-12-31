From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add YourKit-JavaProfiler
Date: Sun, 31 Dec 2023 10:49:51 +0000
Message-ID: <277811.c1872918637@nixpkgs.nixlore.dev>
In-Reply-To: <277811@nixpkgs.nixlore.dev>
References: <277811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277811#issuecomment-1872918637
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [official instructions](https://www.yourkit.com/docs/java-profiler/2023.9/help/running_profiler.jsp), one is apparently not supposed to install this globally, and instead invoke `profiler.sh` or other shell scripts from the unpacked archive.

If I add `yourkit-java` to my `environment.systemPackages` then there’ll be `profiler.sh` in my path. I wonder if the package should/could provide commands like `yourkit-java-profiler`, `yourkit-java-attach`, etc.? The first one could then be the `meta.mainProgram` too.
