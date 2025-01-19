From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermostLatest: init at 10.4.1; mattermost: 9.11.6 -> 9.11.7
Date: Sun, 19 Jan 2025 09:16:05 +0000
Message-ID: <373113.c2600772797@nixpkgs.nixlore.dev>
In-Reply-To: <373113@nixpkgs.nixlore.dev>
References: <373113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373113#issuecomment-2600772797
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Mattermost update snuck in!

https://github.com/mattermost/mattermost/releases/tag/v10.4.1
https://github.com/mattermost/mattermost/releases/tag/v9.11.7

Good opportunity to check the update scripts (which worked well). Had to override one of the NPM dependencies for 10.4.1 so introduced an option for that.

NixOS tests all still pass.
