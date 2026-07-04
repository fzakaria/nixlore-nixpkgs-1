From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] barebox: undrop & update code
Date: Sat, 04 Jul 2026 13:40:13 +0000
Message-ID: <416994.c4882223298@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994#issuecomment-4882223298
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not keen on squashing, since that kind of removes the point of bisecting.

Yes, separate commits are useful, though to keep history manageable nixpkgs documents commit conventions in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions which notes:

> - Create one commit for each logical unit.

I think these commits all fall under "adding barebox" to nixpkgs.

Per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions , this commit should probably be "barebox: init at 2026.06.1". "init" doesn't quite capture that it's an un-drop, but given it was dropped a year ago, and the version is being bumped from 2020 to 2026, I think it's as good as a new package.

To minimise churn, the package file should be `pkgs/by-name/ba/barebox/package.nix`, per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package .

Sorry for these hurdles, your contribution is very much appreciated, and I'm keen to make sure the package fits with the conventions of nixpkgs as it is today. I'm looking forward to building my firmware via nixpkgs. :)
