From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffado: Remove Qt dependency
Date: Tue, 11 Jun 2024 07:43:02 +0000
Message-ID: <306407.c2160019916@nixpkgs.nixlore.dev>
In-Reply-To: <306407@nixpkgs.nixlore.dev>
References: <306407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306407#issuecomment-2160019916
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't look good for ffado's upstream development. Their subversion is down: [http://subversion.ffado.org](http://subversion.ffado.org/)

I [reported it to upstream](https://sourceforge.net/p/ffado/mailman/ffado-devel/thread/20240425221620.213112-1-jtojnar%40gmail.com/#msg58764904) a while ago and I vaguely remember upstream acknowledging that but cannot find the reply.

New patches are still being accepted over the mailing list just fine.

> Do we still want to wait?

I do not think there is any hurry, the metainfo is not really used by anything so waiting for 2.4.9 should be fine.

The only critical thing is https://ffado.org/posts/ffado-2.4.8-tarball_fix/ 🙀 I still need to write an e-mail telling upstream off.

Though, I just noticed the hash update was reverted so it is probably still broken: https://github.com/NixOS/nixpkgs/pull/317396
