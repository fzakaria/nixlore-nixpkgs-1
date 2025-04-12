From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hypothesis: fix downstream flaky test failures
Date: Sat, 12 Apr 2025 09:35:22 +0000
Message-ID: <396831.c2798758881@nixpkgs.nixlore.dev>
In-Reply-To: <396831@nixpkgs.nixlore.dev>
References: <396831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396831#issuecomment-2798758881
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this changes `hypothesis.settings.default.deadline` to `None` in downstream tests, at least one package is affected. Fix is added here.
