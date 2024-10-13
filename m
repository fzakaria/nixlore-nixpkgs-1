From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: remove icon due to hash mismatch
Date: Sun, 13 Oct 2024 12:57:54 +0000
Message-ID: <348232.c2408970422@nixpkgs.nixlore.dev>
In-Reply-To: <348232@nixpkgs.nixlore.dev>
References: <348232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348232#issuecomment-2408970422
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution!

This is caused by the web archive being down, and Hex-Rays updating the icon on their site due to the IDA 9 release. I'm against removing the icon, but would favor if we removed the web archive mirror as long as it's down (due to the [attack](https://www.theverge.com/2024/10/9/24266419/internet-archive-ddos-attack-pop-up-message) on them) for the time being, until we can mirror the new icon again.

Also, please remove the merge commit and rebase c8b5e9352ef81a2f65c57961b4c503aa9eea2ddf onto master instead.
