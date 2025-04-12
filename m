From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.httpx: unset SSL_CERT_FILE in hook
Date: Sat, 12 Apr 2025 13:44:15 +0000
Message-ID: <395400.c2798837570@nixpkgs.nixlore.dev>
In-Reply-To: <395400@nixpkgs.nixlore.dev>
References: <395400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395400#issuecomment-2798837570
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linked PR is orthogonal to this issue. The problem is that the default build environment sets SSL_CERT_FILE to a non-existent path as stated in the PR description.

So perhaps another fix would be to ignore this error on the httpx side.
