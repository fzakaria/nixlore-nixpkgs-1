From: "yadobler" <yadobler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: remove icon due to hash mismatch
Date: Sun, 13 Oct 2024 14:28:31 +0000
Message-ID: <348232.c2409001413@nixpkgs.nixlore.dev>
In-Reply-To: <348232@nixpkgs.nixlore.dev>
References: <348232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348232#issuecomment-2409001413
X-GitHub-Login: yadobler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is caused by the web archive being down, and Hex-Rays updating the icon on their site due to the IDA 9 release. I'm against removing the icon, but would favor if we removed the web archive mirror as long as it's down (due to the [attack](https://www.theverge.com/2024/10/9/24266419/internet-archive-ddos-attack-pop-up-message) on them) for the time being, until we can mirror the new icon again.

Ah makes sense. Yes I don't like it either. I was contemplating using another website but I don't want to without making sure I'm not breaking any copyright / permission issues. 

> Also, please remove the merge commit and rebase c8b5e9352ef81a2f65c57961b4c503aa9eea2ddf onto master instead.

My bad. Shouldn't have tried to sneak around rebasing - would be good if github allowed rebasing on the website.

 Will do so when back home!
