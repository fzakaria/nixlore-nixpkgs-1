From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDotnetModule: allow fetching nuget dependencies at compile time
Date: Wed, 12 Jun 2024 03:37:10 +0000
Message-ID: <314990.c2162041264@nixpkgs.nixlore.dev>
In-Reply-To: <314990@nixpkgs.nixlore.dev>
References: <314990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314990#issuecomment-2162041264
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you any package this new hash can be tested with? Maybe we can also remove the lock file for a package in nixpkgs for testing?

Motivated to get this working again due to the recent ascii regression.

It is unclean, and probably needs to be looked at a lot closer to pull any more recent updates that have been created from the original pr, but it now works, successfully building jellyfin! 
Is there a better name for `nugetSha256` that I can use? It seems like that attribute is already taken by `build-dotnet-global-tools` I believe. For now I'll change it to `lockfileSha256` just to get it the CI working.
