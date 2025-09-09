From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Tue, 09 Sep 2025 14:11:53 +0000
Message-ID: <418955.c3270930772@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3270930772
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we also need some list of apps that should be excluded, so we can remove them from the list in case an app is reported as broken

My gut feeling is that this is actually preferable, even though significantly more work: there's IMHO a major difference between a packaged application behaving as good or bad as it is and something not working at all in _our_ environment.

The one thing I'm unsure about is how we'd qualify this. By checking external dependencies in the docs? Also, this would have to be done whenever the list is refreshed, i.e. more entries are added.
