From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Sun, 17 Nov 2024 07:42:49 +0000
Message-ID: <350590.c2481002626@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2481002626
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to reproduce as well on `x86_64-linux` and got the same result as @NickCao. I think we need detailed repro instructions such as the Nixpkgs commit. And maybe the output of `env | grep JULIA`, whether you have a `~/.julia`, etc.
