From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rocprofiler is broken
Date: Sat, 11 Apr 2026 19:37:04 +0000
Message-ID: <303563.c4230057082@nixpkgs.nixlore.dev>
In-Reply-To: <303563@nixpkgs.nixlore.dev>
References: <303563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303563#issuecomment-4230057082
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the slow turnaround here. Profiling will be fixed by #506820, without it profiler registration doesn't work at runtime as clr isn't hooked up to rocprofiler-register. That failure impacts both old and the newer v3 profiler.
