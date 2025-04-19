From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anytype: 0.45.3 -> 0.46.4
Date: Sat, 19 Apr 2025 16:15:10 +0000
Message-ID: <399709.c2816768712@nixpkgs.nixlore.dev>
In-Reply-To: <399709@nixpkgs.nixlore.dev>
References: <399709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399709#issuecomment-2816768712
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm test driving a nixos-native deployment, with the hope that it'd be stable enough to eventually include in nixpkgs. It is possible I did something wrong, the way they tag releases and publish changelogs for the server components leaves quite a lot to be desired, especially for such a big update as 0.46 is, so there was some guesswork involved on my part. But the fact that I rolled the server back to a zfs snapshot from before doing anything and I still can't log in to the vault after wiping local state (with 0.44 client) makes me feel that the whole setup is even more brittle than I thought and definitely not something I am confident to ship to users as part of nixpkgs (the server module, not the client). I can probably try to do a manual export of the space from a different computer next week, wipe the server clean and import the space in 0.46 and hope for the best, but I don't think it is necessary to block this PR from being merged.
