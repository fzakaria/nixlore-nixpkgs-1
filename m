From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redumper: init at build_657
Date: Sun, 12 Oct 2025 17:39:40 +0000
Message-ID: <364796.c3395023702@nixpkgs.nixlore.dev>
In-Reply-To: <364796@nixpkgs.nixlore.dev>
References: <364796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364796#issuecomment-3395023702
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> though some ofborg checks seem to be stuck in a queued state - anything I can do to unblock those?

The Darwin builders are simply overloaded, not much you can do there. But it is good to see that the Linux builds are passing.
