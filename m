From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Thu, 12 Sep 2024 09:09:02 +0000
Message-ID: <341219.c2345703462@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2345703462
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I asked myself: how much worse can we do? And the answer is, _yes_. This removes, like, most of our Steam package, and replaces it with how Valve intended the runtime to work - no `LD_LIBRARY_PATH` hacks, no confusing linker shenanigans, and a pinch of IFD (that can be removed by improving `buildEnv`).
