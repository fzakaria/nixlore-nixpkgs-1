From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albert: fix plugins dir not apply correctly.
Date: Fri, 28 Jun 2024 20:43:27 +0000
Message-ID: <316337.c2197632406@nixpkgs.nixlore.dev>
In-Reply-To: <316337@nixpkgs.nixlore.dev>
References: <316337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316337#issuecomment-2197632406
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A new albert version was released which changed the path again. I've included the new path in the [update PR](https://github.com/NixOS/nixpkgs/pull/323219), so we might want to close this one in favor of that (unless this PR is merged first, in which case I'll rebase mine).

I've also added a note to check if changes are necessary before updating so hopefully this error doesn't happen again in the future.
