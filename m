From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Sun, 29 Sep 2024 00:17:33 +0000
Message-ID: <343156.c2381033568@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2381033568
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Bot-wxt1221 The Darwin rework is targeting the next staging-next cycle. The IOKitTools addition is [here][1]. Note this branch should be considered unstable as I consolidate the WIP commits then split them back into good commits. It’s also based on master from early August. I need to rebase but not until after I finish cleaning up the history.

[1]: https://github.com/reckenrode/nixpkgs/commit/ee15df501f5068550e1364695a1a1b879d38c379
