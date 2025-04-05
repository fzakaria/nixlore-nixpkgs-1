From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub-to-nix: strip git+ prefix from repository URLs
Date: Sat, 05 Apr 2025 22:07:14 +0000
Message-ID: <395937.r2744995040@nixpkgs.nixlore.dev>
In-Reply-To: <395937@nixpkgs.nixlore.dev>
References: <395937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395937#pullrequestreview-2744995040
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, sorry for not responding earlier.

Thank you for fixing this.
I guess I missed it because `dub-to-nix` cached the source so the fetcher on the nix side didn't ever actually run.
Now that I tried building the fetchpatch-ed git repo with `--check` I see that it actually fails.

Reviewed-by: TomaSajt <TomaSajt@users.noreply.github.com>
