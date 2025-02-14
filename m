From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "devenv: disable telemetry by default"
Date: Fri, 14 Feb 2025 14:45:41 +0000
Message-ID: <381981.c2659517820@nixpkgs.nixlore.dev>
In-Reply-To: <381981@nixpkgs.nixlore.dev>
References: <381981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381981#issuecomment-2659517820
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There were several cases when packages were modified or retracted on request of an author.

There were also several cases where the upstream was explicitly told that we do not agree with what they say and their requests were refused.

However, _as a package maintainer in Nixpkgs_, with overall contribution track record far exceeding just the packages with own upstream involvement, Domen Kozar is clearly in the right to quick-revert a change to a package where waiting to maintainer reaction did not happen at all. 

Even if we later get a policy that switching off telemetry is like fixing bugs and supposed to be accepted, not waiting for maintainer's technical review on whether it is done correctly would still need a strong and clearly articulated reasons.

(I would be moderately in favour of a policy that explicitly says that switching off telemetry is a should-be-accepted improvement, subject to quality review, and with opt-in to telemetry also being a should-be-accepted improvement on top; but not strongly enough to write an RFC on that)
