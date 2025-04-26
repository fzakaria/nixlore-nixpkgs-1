From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hypothesis: fix downstream flaky test failures
Date: Sat, 26 Apr 2025 15:01:52 +0000
Message-ID: <396831.c2832301747@nixpkgs.nixlore.dev>
In-Reply-To: <396831@nixpkgs.nixlore.dev>
References: <396831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396831#issuecomment-2832301747
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python31{0,1,2,3}Packages.hypothesis` and `python31{1,2,3}Packages.mutagen` all build. If issues arise in other packages, the quickest fix would be an `unset CI` in `preCheck`, or a fix similar to what was done for mutagen.
