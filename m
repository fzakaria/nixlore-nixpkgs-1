From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.23.0 -> 1.25.1
Date: Tue, 11 Mar 2025 12:21:39 +0000
Message-ID: <388869.c2713977974@nixpkgs.nixlore.dev>
In-Reply-To: <388869@nixpkgs.nixlore.dev>
References: <388869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388869#issuecomment-2713977974
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsafe due to [krille-chan/fluffychat#1258](https://github.com/krille-chan/fluffychat/issues/1258) right?

Yep, if you're ok with the risk from the possible sidechannel attacks on the encryption then I think it's still fine? That's been my read of the nixpkg policy on it. The owner of the repo also [isn't concerned](https://github.com/krille-chan/fluffychat/issues/1258#issuecomment-2462042138). Not saying it's not viable/not a risk just that it's calculated and people can choose to accept the risk or not!
