From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: treefmt
Date: Sat, 31 May 2025 16:01:16 +0000
Message-ID: <412694.c2925369794@nixpkgs.nixlore.dev>
In-Reply-To: <412694@nixpkgs.nixlore.dev>
References: <412694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412694#issuecomment-2925369794
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it's probably just a matter of running the right jobs on the staging-next branches. I assumed maybe you'd have to merge against failing checks there (right now), but that doesn't really make sense.

Where we need to be able to bypass checks is when working on CI itself. So when I merge a change to the workflows that turns out... breaking the workflows, then I need to be able to bypass that. But that might be the only case.
