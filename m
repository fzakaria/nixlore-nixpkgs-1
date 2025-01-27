From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 27 Jan 2025 15:44:23 +0000
Message-ID: <372170.r2575653625@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#pullrequestreview-2575653625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Me and @hsjobeki looked at this together and only had some minor nits. We approve of this direction overall!

We believe this can be merged without an RFC after resolving these discussion points that were brought up:
- Perhaps having a brief guideline to describe best practices for services depending on other services (https://github.com/NixOS/nixpkgs/pull/372170#pullrequestreview-2537895236)
- A better name for `system.services` that won't be confused with `systemd.services` (https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2578883361)

We believe these points don't need to be addressed in this PR, but can be follow-up work:
- Automated docs for the service-specific options (brought up in discussion with @hsjobeki)
- Establishing best practices for config generation, "/etc", etc. (https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2604175388)

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
