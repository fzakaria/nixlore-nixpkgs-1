From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Sun, 08 Sep 2024 08:23:43 +0000
Message-ID: <292641.c2336595589@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2336595589
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pinpox For consistency sake and easier discoverability, would you mind if the package `museum` were renamed to `ente-server`? This would be in line with the package name ente itself is using, i.e., the official docker image is called `ghcr.io/ente-io/server` and the source code lives in `https://github.com/ente-io/ente/tree/main/server`.
I don't think using the Go module name as the package name makes much sense here.
Second, the package version for `museum` (or `ente-server`) should be `0.9.30`, not `photos-v0.9.30` (which is what you are also using now in your `ente-web` PR).

If this would be acceptable for you, I'd also be happy to open the pull request for this change.
