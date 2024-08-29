From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Thu, 29 Aug 2024 15:13:43 +0000
Message-ID: <335277.r2269130305@nixpkgs.nixlore.dev>
In-Reply-To: <335277@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#pullrequestreview-2269130305
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you beat me to it :) LGTM in principle, a couple nits.

I’d like to add `passthru` stuff to run upstream’s tests against Vim’s `xxd` but that can wait until this is in‐tree.
