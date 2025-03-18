From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mudlet: 4.17.2 -> 4.19.1
Date: Tue, 18 Mar 2025 09:32:14 +0000
Message-ID: <389652.c2732297794@nixpkgs.nixlore.dev>
In-Reply-To: <389652@nixpkgs.nixlore.dev>
References: <389652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389652#issuecomment-2732297794
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The breakage on Darwin looks very similar to last time: even though we disable the built-in updater SparkleUpdater, it still seems to include sparkle in the build process. I have tried to override both the USE_UPDATER and WITH_UPDATER flags with no success yet...
