From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Fri, 13 Jun 2025 15:11:58 +0000
Message-ID: <411718.c2970706738@nixpkgs.nixlore.dev>
In-Reply-To: <411718@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#issuecomment-2970706738
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking these packages as broken just because they failed their unit tests may be a bit heavy-handed. In the past, there have been packages which fail their built-in unit tests for one reason or another, and the previous version was broken in the same way.

We should look at the test logs to see what the reported failures are before we make a decision.
