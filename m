From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.mdformat-gfm: fix build
Date: Thu, 01 Feb 2024 14:11:00 +0000
Message-ID: <283013.r1856605592@nixpkgs.nixlore.dev>
In-Reply-To: <283013@nixpkgs.nixlore.dev>
References: <283013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283013#pullrequestreview-1856605592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> This constraint has been relaxed [here](https://github.com/hukkin/mdformat-gfm/commit/e60f449674d8f8dc91f9e348dd1c08d1ddc244ff) but it hasn't been released yet. This commit uses the latest commit of the mdformat-gfm project to fix the build.

This means we are no longer using 0.3.5 so version must be changed. Also since the commit is literally just removing the upper constraint, we could use pythonRelaxDepsHook to release that without changing src at all.
