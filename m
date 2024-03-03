From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 4.7.2 -> 4.7.3
Date: Sun, 03 Mar 2024 23:28:25 +0000
Message-ID: <292673.c1975396528@nixpkgs.nixlore.dev>
In-Reply-To: <292673@nixpkgs.nixlore.dev>
References: <292673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292673#issuecomment-1975396528
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That `meta.changelog` is broken. Either it was broken when I added it in 39c6139dd54fbe5c5ff835339f028ef765dca276 or I broke it in 07347b5352cd1.

If I forget to push a fix to this branch in the upcoming days, feel free to merge anyways (if anybody else gets around to testing) and we'll take care of this in another PR.
