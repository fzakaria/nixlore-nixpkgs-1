From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Tue, 11 Feb 2025 06:33:11 +0000
Message-ID: <366922.c2649916462@nixpkgs.nixlore.dev>
In-Reply-To: <366922@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#issuecomment-2649916462
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That does seem a more robust way of handling it. Any reason to not try that one out, @getchoo ?

Nope, this just slipped my inbox!

I am a *little* hesitant to add this though, as I'm not completely sure *why* they're making some of these changes (as I'd hope upstream would do most of the heavy lifting here) and like you said, I'm not sure they're super applicable here

If any issues come up from the one I have, I will gladly move to this instead
