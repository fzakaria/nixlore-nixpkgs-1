From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 15:17:14 +0000
Message-ID: <416808.c2977058044@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2977058044
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the second round of fixes the first manually triggered run was successful: https://github.com/NixOS/nixpkgs/actions/runs/15684644647/job/44184623606

It went through 34 PRs in 7 seconds. Installing the dependency.. takes 22 seconds compared to that.

Also confirmed in #417251 that it actually works and adds some labels.

> To @MattSturgeon's point about running more frequently, I agree that's the likely next PR, and it's as simple as going from `37 * * * *` to `7,22,37,52 * * * *`.

Let's wait for a scheduled run to go off, but yes, this should be easily doable. Maybe even more.
