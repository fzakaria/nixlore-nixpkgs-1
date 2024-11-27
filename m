From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: Steam runtime error
Date: Wed, 27 Nov 2024 14:03:16 +0000
Message-ID: <359483.c2503960986@nixpkgs.nixlore.dev>
In-Reply-To: <359483@nixpkgs.nixlore.dev>
References: <359483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359483#issuecomment-2503960986
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking! Removing the overlay didn't change anything. Some steps I've done are disabling Steam beta, removing ~/.local/share/Steam & resetting up Steam, and removing the `extraLibraries` I put in for `steam-run` compatibility. The odd thing is games on Heroic run fine with my current setup with the Steam Runtime, it's only Bottles experiencing the problem. I'll be troubleshooting further to see what it is, but no leads so far.
