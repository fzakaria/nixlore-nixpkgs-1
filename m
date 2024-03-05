From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkKdeDerivation: set the expected UTF-8 locale
Date: Tue, 05 Mar 2024 19:22:11 +0000
Message-ID: <293507.c1979477553@nixpkgs.nixlore.dev>
In-Reply-To: <293507@nixpkgs.nixlore.dev>
References: <293507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293507#issuecomment-1979477553
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, it's 2024, we *really* should be expecting utf8 everywhere. You could also argue that this should be part of the qt6 build infra as all qt6 applications require this. But adding it here will at least shut up a lot of the builds.
