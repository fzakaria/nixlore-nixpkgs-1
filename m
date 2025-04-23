From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Wed, 23 Apr 2025 00:08:00 +0000
Message-ID: <318226.c2822750639@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2822750639
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > yes, because they don't work.
> 
> Is there an upstream issue?

I apologize -- I have no idea what you're trying to do. please test your change and open a new PR. the 80 some comments in this PR log the various methods I tried and why we ended up with the cmake patch. To test the various changes I looked at all the packages which had `cmake` in the `nativeBuildInputs` and then built most of them.

looking over your patch I am pretty sure it doesn't work given these are cmake variables you're modifying and not env vars and you're not passing them via `-D` on the command line to cmake.

I'd ask if you even tried your patch to see if anything works but I don't think that a response belongs in this PR comments and you need to open up a new PR.
