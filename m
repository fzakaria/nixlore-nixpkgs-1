From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airbuddy: 2.7.1 -> 2.7.2
Date: Thu, 04 Apr 2024 16:34:49 +0000
Message-ID: <301443.c2037681010@nixpkgs.nixlore.dev>
In-Reply-To: <301443@nixpkgs.nixlore.dev>
References: <301443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301443#issuecomment-2037681010
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stepbrobd Anything we can do for this? For example, use URLs from web.archive.org?

Indeed, seems like the the old URL scheme (`https://download.airbuddy.app/WebDownload/AirBuddy<optional version string>.dmg`) returns the latest build regardless of the version number. They've changed the artifact URL formatting to `https://su.airbuddy.app/<random string>/AirBuddy_v<version string>.dmg` according to [airbuddy's homebrew page](https://formulae.brew.sh/api/cask/airbuddy.json).

Perhaps we can add a passthru update script to keep the package update-to-date based on homebrew API instead of using internet archive URLs?
