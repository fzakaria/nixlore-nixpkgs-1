From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bambu-studio: add patches for Boost 1.86
Date: Sat, 28 Dec 2024 18:17:08 +0000
Message-ID: <359120.c2564395187@nixpkgs.nixlore.dev>
In-Reply-To: <359120@nixpkgs.nixlore.dev>
References: <359120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359120#issuecomment-2564395187
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are almost all from the [linked upstream PR](https://github.com/bambulab/BambuStudio/pull/3968) that has sadly stalled. Migrating packages to newer versions of Boost helps us cut down on the very large number of Boost versions we currently ship. It would be ideal if they were merged upstream, though, yes, but unfortunately it seems like a lot of PRs aren’t getting upstream attention.
