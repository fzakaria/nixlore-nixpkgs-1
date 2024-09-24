From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Beef
Date: Tue, 24 Sep 2024 11:23:38 +0000
Message-ID: <344087.c2370986773@nixpkgs.nixlore.dev>
In-Reply-To: <344087@nixpkgs.nixlore.dev>
References: <344087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344087#issuecomment-2370986773
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use a specific git revision instead of master and update it time-to-time.

The version format would be `latestStableVersion-unstable-yyyy-MM-dd`.

Where `yyyy-MM-dd` is the date of the selected commit.

See https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning
