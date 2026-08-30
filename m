From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sun, 30 Aug 2026 03:04:49 +0000
Message-ID: <408168.c5466378939@nixpkgs.nixlore.dev>
In-Reply-To: <408168@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#issuecomment-5466378939
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one thing of note here is that docopts.sh seems to be designed for a world where all the command-line utilities are installed to a system directory, like `/usr/bin`. It was not designed to work well if those are not present in `$PATH` always. This was the main difficulty getting this to work in Nixpkgs.

I would consider working with upstream on this to fix it, assuming upstream is still active. However I am unable to personally participate for now due to other commitments and thus limited availability to work on Nixpkgs things that I do not myself use.
