From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: build from source
Date: Fri, 29 Nov 2024 15:02:40 +0000
Message-ID: <333546.c2507991272@nixpkgs.nixlore.dev>
In-Reply-To: <333546@nixpkgs.nixlore.dev>
References: <333546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333546#issuecomment-2507991272
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @reckenrode, thanks a lot for taking the time to review my PR. It seems like my PR has helped spot an issue with the Swift wrapper.

If we're only left with `error: underlying Objective-C module 'Kit' not found`, what can be done about it?
