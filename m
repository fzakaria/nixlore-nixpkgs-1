From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 14:17:28 +0000
Message-ID: <406825.c2883982264@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2883982264
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example, we could probably reduce the waiting, if we don't wait for the whole eval workflow to finish (which includes process and tag), but only up to the point where the intermediate results are available.

I actually was writing some code for just that, but had some less-than-trivial logic issues so discarded it for now. Want me to propose it in another PR once we get this sorted? :)
