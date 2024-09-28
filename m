From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Sat, 28 Sep 2024 02:49:43 +0000
Message-ID: <343383.c2380374767@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2380374767
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just went over the release history for the last 10 minor version releases and it seems like the python version of playwright lags behind the main package about 7-10 days. Not an ideal situation to force playwright to wait for playwright-python there's just no reason a package should be tied to some downstream dependent especially one that gets 6MM weekly downloads.
