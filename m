From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wagtail: relax django-taggit dependency
Date: Mon, 15 Jan 2024 06:34:04 +0000
Message-ID: <275356.c1891388090@nixpkgs.nixlore.dev>
In-Reply-To: <275356@nixpkgs.nixlore.dev>
References: <275356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275356#issuecomment-1891388090
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao see the notes in the PR description:

> I have no idea why the `python3Packages.wagtail` package can be built, and why building the `python3Packages.wagtail-localize` package (which depends on wagtail) fails.

This PR fixes building the `python3Packages.wagtail-localize` package (the `python3Packages.wagtail` package should theoretically fail to build on master, I don't know why it doesn't).
