From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libimobiledevice-drvs: update all with major rebuilds
Date: Tue, 01 Oct 2024 03:57:39 +0000
Message-ID: <342961.c2384734056@nixpkgs.nixlore.dev>
In-Reply-To: <342961@nixpkgs.nixlore.dev>
References: <342961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342961#issuecomment-2384734056
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ayatana-indicator-datetime`: fails during testing phase with a file not found to a temp directory.
`power-profiles-daemon`: fails during testing phase vanishing_hold timeout.

Both succeed when built independently, but fail when run as part of the larger `nixpkgs-review`.
