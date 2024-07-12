From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: don't use distutils
Date: Fri, 12 Jul 2024 21:24:21 +0000
Message-ID: <326607.r2175762335@nixpkgs.nixlore.dev>
In-Reply-To: <326607@nixpkgs.nixlore.dev>
References: <326607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326607#pullrequestreview-2175762335
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall it's good. I suppose one could argue for my version since using setup.py directly is discouraged, but also avoiding the patch here is desirable.

I'll have to build and test the wayland thing to ensure it doesn't break, but then I'll approve.
