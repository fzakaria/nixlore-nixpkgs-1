From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fix `release-cuda` eval errors
Date: Tue, 11 Mar 2025 22:08:55 +0000
Message-ID: <379768.c2715813360@nixpkgs.nixlore.dev>
In-Reply-To: <379768@nixpkgs.nixlore.dev>
References: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768#issuecomment-2715813360
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in one of the threads and on matrix. Commits in the latest force-push remove the overengineered `filterPackagePredicates` logic in favor of just setting `badPlatformsConditions` and `hydraPlatforms` for problematic packages as appropriate.

This should be ready to merge unless someone has any further concerns.
