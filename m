From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igir: use autoPatchelfHook
Date: Wed, 10 Jan 2024 18:54:37 +0000
Message-ID: <279842.c1885438107@nixpkgs.nixlore.dev>
In-Reply-To: <279842@nixpkgs.nixlore.dev>
References: <279842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279842#issuecomment-1885438107
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah thanks, indeed ... I tested `igir` on a random 7z of mine before doing this PR and I was sure it worked, as I remember having a different error that doesn't say "Could not start dynamically linked executable" ... Except that this is the error I'm getting now. The only explanation i see is that I went too fast on it and didn't see that error. So this problem might be more complicated to solve than I thought ...

Do you happen to have a proper DAT collection that's in a 7z file, so I can test this properly ?
