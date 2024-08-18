From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Sun, 18 Aug 2024 12:13:31 +0000
Message-ID: <335016.c2295240157@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2295240157
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the reason behind the `|| true` here? Shouldn't this just fail -- leading to us potentially having caught this much earlier / perhaps prior to merge?

I kept it as close as it was initially, I'm guessing it was made this way because it is a debugging thing and it should not be a big deal if it breaks.
