From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot fetch patch for bzip2
Date: Tue, 31 Dec 2024 16:13:43 +0000
Message-ID: <313301.c2566565968@nixpkgs.nixlore.dev>
In-Reply-To: <313301@nixpkgs.nixlore.dev>
References: <313301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313301#issuecomment-2566565968
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This derivation is failing again, but the server isn't down, I can get the patch with Firefox (and Emacs[^1]), but the derivation fails.

I suspect that Firefox and Emacs may have used `http://`, which gets a permanent redirect to https://ftp.suse.com/pub/people/sbrabec/bzip2/for_downstream/bzip2-1.0.6.2-autoconfiscated.patch and served properly.

It may be a good idea to find a new mirror, or to list multiple ones if that's possible.


[^1]: Weirdly enough it was my default handler for links and also worked, didn't know Emacs would do that.
