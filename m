From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport release-23.11] appflowy: 0.3.8. -> 0.5.4
Date: Mon, 06 May 2024 01:25:26 +0000
Message-ID: <303905.c2095049747@nixpkgs.nixlore.dev>
In-Reply-To: <303905@nixpkgs.nixlore.dev>
References: <303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303905#issuecomment-2095049747
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firstly, I'm not in charge here, so it's not really my call to make, and I'm not going to stop this. However, keep in mind that it's not as though you'd be _denying_ people the use of the newer version by not bumping - users can easily mix & match packages from stable & unstable.

Remember, when you make a significant version bump in stable, it's effectively a "surprise" software update for users, who shouldn't have to expect significant bumps when following the stable branch, and as such won't have a chance to e.g. take backups beforehand in case an upgrade goes bad. To what extent can you guarantee that this upgrade won't cause any users data loss?
