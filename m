From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.55.0 -> 2.56.0
Date: Mon, 15 Jan 2024 19:59:30 +0000
Message-ID: <281183.c1892707861@nixpkgs.nixlore.dev>
In-Reply-To: <281183@nixpkgs.nixlore.dev>
References: <281183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281183#issuecomment-1892707861
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't seem to figure out the issue that is making the test failing, right now, it seems so weird.

For the same dependencies, 2.55.0 tests are passing but 2.56.0 is not, both tests are the same, how the heck ? And I doubt `azure-cli` would get released with broken tests.

I believe the `azure-cli` tests have been passing test for this release, however I can't access the detailed build logs : https://github.com/Azure/azure-cli/pull/28121/checks?check_run_id=20112571131 so I'm really not sure what's changing the tests behaviors for this release.

EDIT : About cherry-picking the fix commit on Master, I guess you should, but it would be great to have someone else insight
