From: "bakerboy448" <bakerboy448@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sonarr
Date: Mon, 02 Dec 2024 12:44:06 +0000
Message-ID: <360592.c2511444090@nixpkgs.nixlore.dev>
In-Reply-To: <360592@nixpkgs.nixlore.dev>
References: <360592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360592#issuecomment-2511444090
X-GitHub-Login: bakerboy448
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbling here from the Starrs / Sonarr - so apologies for the slight off topic

- why is Sonarr being built rather than using the pre-compiled binaries like Radarr, Prowlarr, etc?
- Replacing Sonarr's bundled customized ffprobe is problematic and will cause unexpected media info results for files. A recent issue was seen with Radarr where the arch maintainer was removing the bundled ffprobe and replacing with the system one causing material audio parsing issues and download loops

> It takes a lot of effort for them to properly update to .NET 8

https://github.com/Sonarr/Sonarr/pull/7443

correct they'll be done in due time. It's not just the apps themselves, but the build servers and associated dependencies 

Sonarr has ~2 developers working on the project + upstream metadata

prowlarr, radarr, lidarr have ~1 ish

readarr, whisparr have ~noneish 

last heard was keeping bsd support - requiring custom build - and older systems support being dropped with net8.0 were the blockers being worked through
