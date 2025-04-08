From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] centrifugo: 5.4.9 -> 6.1.0
Date: Tue, 08 Apr 2025 08:33:57 +0000
Message-ID: <396824.c2785664653@nixpkgs.nixlore.dev>
In-Reply-To: <396824@nixpkgs.nixlore.dev>
References: <396824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396824#issuecomment-2785664653
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Valodim, since it’s a major version bump, can you please add a release note to `doc/release-notes/rl-2505.section.md`?

Done. I also added an assertion with a warning that checks whether `name` or `port` is set, which were likely in a v5 config but are no longer in v6.
