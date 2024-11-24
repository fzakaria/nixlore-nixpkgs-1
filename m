From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 2.0.0 -> 2.1.4
Date: Sun, 24 Nov 2024 17:43:47 +0000
Message-ID: <356221.r2456761363@nixpkgs.nixlore.dev>
In-Reply-To: <356221@nixpkgs.nixlore.dev>
References: <356221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356221#pullrequestreview-2456761363
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, but in my opinion, this should be split into multiple commits: one commit for the package update, one for package reformatting, one for the update script refactoring, one for the module changes and one for the test changes.
