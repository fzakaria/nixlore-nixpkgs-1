From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sat, 24 May 2025 12:47:12 +0000
Message-ID: <394621.c2906814991@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#issuecomment-2906814991
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI I tried building this against the latest `master` branch I got an error `Type error: Parameter 'activity' implicitly has an 'any' type`. Sorry, I've lost the scrollback with the specifics, but I wanted to give a heads up that there seem to be some recent changes that interfered with this.

I really can not figure out why suddenly `npm build` is also checking typescript issues. It does not do it if I just run it in the spliit repo but only when using buildNpmPackage.
But I also can not find any relevant changes to buildNpmPackage.
What should i do? I doubt I can bisect the whole nixpkgs repo with my change.
