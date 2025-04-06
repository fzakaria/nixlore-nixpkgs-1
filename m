From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Sun, 06 Apr 2025 22:12:32 +0000
Message-ID: <394797.c2781697295@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2781697295
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `maintainers` attribute imo loosely defines the team but `teams` defines a more coordinated group. This gives consumers of `meta` more information on who owns the package. This allows us to find packages based on whether they're "critical" for release based on the release ping attribute in the team. It's also possible to ping just the team rather than the maintainers. `maintainers = team.members` doesn't communicate the actual team because `team` isn't visible, only the members.
