From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS with systemd-boot results in "security hole" warnings
Date: Thu, 11 Jan 2024 18:39:02 +0000
Message-ID: <279362.c1887748085@nixpkgs.nixlore.dev>
In-Reply-To: <279362@nixpkgs.nixlore.dev>
References: <279362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279362#issuecomment-1887748085
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't recall. It's just the fix that was in my system flake module for orchestrating boot processes. If `umask` is equivalent to `fmask`/`dmask`, then it makes sense to use that -- although I do tend to prefer to be explicit about user/group ownership wherever possible.
