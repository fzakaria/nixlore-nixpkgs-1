From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Wed, 15 Jan 2025 15:32:01 +0000
Message-ID: <356109.c2593223889@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#issuecomment-2593223889
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've build and linked the gradle package from this PR locally and verified I can build projects, so from that PoV this change is good. I've also noticed that this upgrade fixes https://github.com/gradle/gradle/issues/32006, so we should merge it rather sooner than later. In order to fix the console issue above I had to remove `$GRADLE_HOME/native` so that is was rebuild. I'm not sure if that will be required for everybody once this PR is merged. if so, it should be documented somewhere.
