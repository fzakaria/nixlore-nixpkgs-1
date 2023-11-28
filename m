From: "taha-yassine" <taha-yassine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexText: does not work with Inkscape
Date: Tue, 28 Nov 2023 20:10:46 +0000
Message-ID: <270509.c1830644577@nixpkgs.nixlore.dev>
In-Reply-To: <270509@nixpkgs.nixlore.dev>
References: <270509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270509#issuecomment-1830644577
X-GitHub-Login: taha-yassine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm, it opens pretty much instantly for me on current nixos-unstable ([5a09cb4](https://github.com/NixOS/nixpkgs/commit/5a09cb4b393d58f9ed0d9ca1555016a8543c2ac8)). Do you see any error messages in the terminal where you opened Inkscape?

No error message is reported on the terminal. Is there a flag I should add to the command for verbosity?
I had someone else test this and they reported the same behavior.
Something else I noticed is that Inkscape returns to normal if I let it hang for 1 or 2 minutes, but no sign of the extension's window.
