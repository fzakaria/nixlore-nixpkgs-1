From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [24.05] gh: 2.49.2 -> 2.63.0
Date: Sat, 30 Nov 2024 11:48:30 +0000
Message-ID: <359431.c2508934962@nixpkgs.nixlore.dev>
In-Reply-To: <359431@nixpkgs.nixlore.dev>
References: <359431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359431#issuecomment-2508934962
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the approach and backported the version bumps, looking at the changelogs I did not see an explicit breaking change.

I went this way because the changes for https://github.com/cli/cli/security/advisories/GHSA-jwcm-9g39-pmcw seems to be split in various patches and do not seem to apply cleanly.
