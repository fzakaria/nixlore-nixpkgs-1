From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igir: use autoPatchelfHook
Date: Fri, 26 Jan 2024 17:55:33 +0000
Message-ID: <279842.c1912458562@nixpkgs.nixlore.dev>
In-Reply-To: <279842@nixpkgs.nixlore.dev>
References: <279842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279842#issuecomment-1912458562
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after thinking long enough about it the solution is quite simple: I just use `autoPatchelfHook` to patch the bundled binary so that you can use it.

I've now tested it properly, after all I could just make myself a 7z that contains a DAT from the DATs I have ... It works.
