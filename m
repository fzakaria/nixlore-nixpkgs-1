From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot import apprise
Date: Sat, 27 Dec 2025 00:26:06 +0000
Message-ID: <345476.c3693513970@nixpkgs.nixlore.dev>
In-Reply-To: <345476@nixpkgs.nixlore.dev>
References: <345476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345476#issuecomment-3693513970
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that the `apprise` Python library is not available. I added `apprise` to systemPackages, it's now available on the $PATH, but borgmatic can still not find it. Does someone have an idea how to fix that?
