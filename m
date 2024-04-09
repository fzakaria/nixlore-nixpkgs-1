From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] warp-terminal: 0.2024.03.26.08.02.stable_02 -> 0.2024.04.02.08.02.stable_01
Date: Tue, 09 Apr 2024 21:43:26 +0000
Message-ID: <302933.c2046097950@nixpkgs.nixlore.dev>
In-Reply-To: <302933@nixpkgs.nixlore.dev>
References: <302933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302933#issuecomment-2046097950
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automated backport failed in #302079 because #300326 was not backported so something like `git cherry-pick -x 4844f7dad30a6b8f7aa39ab709c306e5b5fe0945 7872e50e11b94fc42c14dae8fb22f9ea16a63921` should do the trick
