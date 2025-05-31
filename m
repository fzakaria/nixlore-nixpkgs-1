From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaldi: treefmt
Date: Sat, 31 May 2025 15:47:52 +0000
Message-ID: <412694.c2925354188@nixpkgs.nixlore.dev>
In-Reply-To: <412694@nixpkgs.nixlore.dev>
References: <412694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412694#issuecomment-2925354188
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, interesting. I think "required checks" would help in this case. I played a little bit with them yesterday, and I received an error while trying to push (Edit: the merge to the target branch!) when not all checks were green. So this should prevent this from happening.
