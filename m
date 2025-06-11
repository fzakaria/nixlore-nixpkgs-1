From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Team request - NixOS/browser-maintainers
Date: Wed, 11 Jun 2025 15:20:42 +0000
Message-ID: <415695.c2963246595@nixpkgs.nixlore.dev>
In-Reply-To: <415695@nixpkgs.nixlore.dev>
References: <415695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2963246595
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Realistically the average committer will have one primary browser they use and may therefore be motivated to maintain.

Maintenance means staying up to date with the release schedule, doing timely updates, lots of (lonely) due diligence, because we absolutely cannot break people's browser. That means building and testing the browser across various platforms and retesting it for backports, where they get rebuilt against a different set of dependencies. On top comes triaging issues and interacting with the upstream.

 I remain unconvinced that your plan to create a browser taskforce can be sustainable.
