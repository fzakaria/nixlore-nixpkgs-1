From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Temporary disable qtile-extras' strava widget tests
Date: Sun, 03 Dec 2023 18:34:18 +0000
Message-ID: <271753.c1837562663@nixpkgs.nixlore.dev>
In-Reply-To: <271753@nixpkgs.nixlore.dev>
References: <271753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271753#issuecomment-1837562663
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt yes, of course I can squash them. But anyway the PR has that red cross "No channel PR / This PR is is targeting a channel branch (pull_request)" though the target branch is "release-*". And I don't know what to do with it.

@a-n-n-a-l-e-e My intention is to fix a broken package in the stable (23.11) asap. Except for the strava widget, everything else (i.e. other widgets) work well for me. Surely we need to bump the issue to the upstream developers but I don't know how long it can take.
