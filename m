From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wg-netns: init at 2.3.4
Date: Mon, 11 Nov 2024 12:58:42 +0000
Message-ID: <338770.c2468121834@nixpkgs.nixlore.dev>
In-Reply-To: <338770@nixpkgs.nixlore.dev>
References: <338770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338770#issuecomment-2468121834
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unsure why job OfBorg / wg-netns.passthru.tests on aarch64-darwin is pending, since platforms is Linux only.

It is pending until it is "run", which will immediately mark it as skipped.
