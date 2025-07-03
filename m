From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: crashes when creating a new score
Date: Thu, 03 Jul 2025 17:31:26 +0000
Message-ID: <421625.c3033032633@nixpkgs.nixlore.dev>
In-Reply-To: <421625@nixpkgs.nixlore.dev>
References: <421625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421625#issuecomment-3033032633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm TBH I haven't used musescore in a while now. For sure though, there are numerous issues in our distribution of it - [some](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20musescore) have been patched on our end, and some are still waiting for the next upstream release. See:

- https://github.com/orgs/musescore/projects/82

I created a ~~draft~~ PR preparing for the next upstream release update here:

- https://github.com/NixOS/nixpkgs/pull/422159

I haven't yet checked it compiles successfully, I only checked it passed the configure phase.
