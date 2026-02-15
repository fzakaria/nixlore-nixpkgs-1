From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Sun, 15 Feb 2026 23:48:27 +0000
Message-ID: <379864.c3905520245@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3905520245
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @con-f-use for the review!

The 775 permissions are for sure an oversight. Will amend to 444.

Regarding replacing binary paths I had a look at resholve but I don't think my nix knowledge is enough to use it. It also forces to use `ALLOW_INSECURE` in builds due to python 2.7 and I'm not that happy about it. I'm proceeding with a postInstall script that replaces all occurrences, as that is simpler to understand. Shoudl have something to test by end of week.
