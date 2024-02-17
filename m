From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.21.0 -> 1.22.1
Date: Sat, 17 Feb 2024 11:19:09 +0000
Message-ID: <289371.c1949940857@nixpkgs.nixlore.dev>
In-Reply-To: <289371@nixpkgs.nixlore.dev>
References: <289371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289371#issuecomment-1949940857
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Why did you skip select_poll_fd on all platforms? Shouldn't it be enough to skip it only on one platform that is broken?

Sure, that would probably be enough. I dont know on what platforms it still works tough. On linux x86_64 at least it is broken.

>     2. I prefer you keep installPhase as it is and just add another install command. This is not code golf, I prefer simplicity and being explicit rather than using less characters.

will do
