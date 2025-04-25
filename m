From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3lock{,-color}: fails to unlock with pam_warn
Date: Fri, 25 Apr 2025 22:46:50 +0000
Message-ID: <401891.c2831557162@nixpkgs.nixlore.dev>
In-Reply-To: <401891@nixpkgs.nixlore.dev>
References: <401891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401891#issuecomment-2831557162
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh. presumably this is caused by <https://github.com/NixOS/nixpkgs/pull/399051>? I guess setting either `programs.i3lock.enable` or `security.pam.services.i3lock.enable` would fix this, I will verify tomorrow (and post an announcement in the discourse breaking changes thread if so, this is a frustratingly subtle problem to encounter)
