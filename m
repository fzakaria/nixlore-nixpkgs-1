From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Sun, 13 Apr 2025 00:28:04 +0000
Message-ID: <395400.c2799300024@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-2799300024
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't access the network anyway, this ought to be safe. I think it's still redundant, because the PR I linked would cause $SSL_CERT_FILE to be set to a file that exists.

(unless there's some difference between "stdenv" and what you describe as "the default build setup" which I'm missing, there's a lot going on 😅 )

But that other PR has been sitting unmerged for a while, so this should unblock you if you don't actually use the network.
