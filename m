From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: new xen option fails to work
Date: Tue, 12 Nov 2024 21:18:42 +0000
Message-ID: <350051.c2471604666@nixpkgs.nixlore.dev>
In-Reply-To: <350051@nixpkgs.nixlore.dev>
References: <350051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350051#issuecomment-2471604666
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qubes branch has many compatibility fixes as part of qubes-vmm-xen package, it might make sense to use xen from this package on laptop, even if not using qubes itself.

Your issue, however, sounds like something to be fixed by "cpufreq=xen:hwp=off" kernel cmdline argument (As per workaround from qubes-issues)
