From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Mon, 25 Nov 2024 13:06:31 +0000
Message-ID: <358533.c2497975640@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2497975640
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `knownVulnerabilities` going to have any impact on building or caching these packages (and dependencies), or is it just an informational thing?

> This should be backported to 24.05 too, but the more pressing issue there is that it seems like even security updates for the in‐support versions were not backported throughout the release cycle.

This is probably my fault for not being on top of backports.  Should I make a PR specifically to backport the updates with minimal changes?
