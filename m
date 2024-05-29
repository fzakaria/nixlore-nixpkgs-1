From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't update my system due to a weird bug with `systemd-boot-builder.py`
Date: Wed, 29 May 2024 09:04:16 +0000
Message-ID: <315547.c2136913165@nixpkgs.nixlore.dev>
In-Reply-To: <315547@nixpkgs.nixlore.dev>
References: <315547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315547#issuecomment-2136913165
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i also backported that fix to cppnix, but it's not in a 2.18 release. i would personally recommend running Lix if you want a reliable Nix implementation. https://github.com/NixOS/nix/pull/10172

(you may notice that that bug took several *months* to fix from the point of someone literally putting the fix patch in an issue comment to me noticing it while triaging cppnix issues for lix and fixing the bug :/)
