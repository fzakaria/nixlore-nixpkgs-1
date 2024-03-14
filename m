From: "LichHunter" <LichHunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: async-profiler-2.9
Date: Thu, 14 Mar 2024 11:01:04 +0000
Message-ID: <295642.c1997178467@nixpkgs.nixlore.dev>
In-Reply-To: <295642@nixpkgs.nixlore.dev>
References: <295642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295642#issuecomment-1997178467
X-GitHub-Login: LichHunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after some research I've found that this is happening cause jdk21 is now default java and previously it was jd19. 
This async-profiler is used in jetbrains intellij package.
I was not able to override version as I lack knowledge how to do it, perhaps someone will be about to help with it?
Thank you
