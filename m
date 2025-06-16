From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 12:58:35 +0000
Message-ID: <416808.c2976561891@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976561891
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will see whether that affects all PRs or just the scheduled job. If it affects all PRs, we might want to revert. If it only affects the scheduled run and maybe a specific PR, we can keep it in. Looks like it might be specific about a certain PR.

PRs are now passing again, so I'll keep it as is and investigate further for which PR exactly it breaks down.
