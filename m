From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] woodpecker-{agent,cli,server}: 2.8.3 -> 3.0.1, invert deprecation wrapper for woodpecker-cli
Date: Tue, 21 Jan 2025 19:16:26 +0000
Message-ID: <375606.c2605545347@nixpkgs.nixlore.dev>
In-Reply-To: <375606@nixpkgs.nixlore.dev>
References: <375606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375606#issuecomment-2605545347
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @emilylange!

~~Is the change to the cli naming scheme worth it to add to the changelog? I'm leaning towards probably not since there is the warning in the package, but figured I'd ask you since you have more experience with this process.~~
Edit: Nvm, I wrote this before the PR was merged, but ended up being merged before I posted.

Unrelated to the cli name change, since nixkpgs has pnpm helpers now, should we (for a future PR) think about switching to them instead of using the pre-built deps fetched from the release assets? I've been playing around with it in some spare time, but am running into some issues with the upgrade script (mainly around ensuring the correct hashes are swapped into the correct places.
