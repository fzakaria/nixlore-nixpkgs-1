From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squid: add config validation
Date: Mon, 27 Jan 2025 02:08:26 +0000
Message-ID: <376759.c2614727651@nixpkgs.nixlore.dev>
In-Reply-To: <376759@nixpkgs.nixlore.dev>
References: <376759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376759#issuecomment-2614727651
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the thorough response and quick review.

I feel you pain with the overhead on tests (it hurts me on another project with ZFS) but they seem like the way to go for at least nixpkgs. They also do have some advantages when you embrace NixOS for everything.

I'll try to make a basic one for squid to make future updates/PRs easier to review.
