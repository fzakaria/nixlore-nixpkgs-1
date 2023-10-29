From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: heroic
Date: Sun, 29 Oct 2023 18:12:28 +0000
Message-ID: <264156.c1784186930@nixpkgs.nixlore.dev>
In-Reply-To: <264156@nixpkgs.nixlore.dev>
References: <264156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264156#issuecomment-1784186930
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current stable release of Heroic breaks on any later version of Electron.  Upstream just yesterday merged a PR to upgrade to Electron 27 into the `main` branch, and there is ongoing work to fix regressions from this update, so hopefully this can be fixed in nixpkgs when the next upstream release comes out.
