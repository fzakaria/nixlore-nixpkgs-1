From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Tue, 13 May 2025 09:18:53 +0000
Message-ID: <405320.c2875687587@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2875687587
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, then you could probably find something in the coredump, but don't have enough experience with those to draw any conclusions from them as to why it crashed. Very weird. I don't know if you want to try it, but in a clean install, (or with a [microvm](https://github.com/astro/microvm.nix) I suppose) you should not get the crash, right?

Also, it could be a kernel problem: you are on `linux_latest`, but `linux_default` was kept at `6.12` on purpose, due to certain issues I can't entirely remember. Could you try on the default kernel?

I am not sure I can help you with this problem. I would also send a bug report to upstream so they could assist you in getting it working again I suppose...
