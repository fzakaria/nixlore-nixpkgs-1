From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Mon, 07 Jul 2025 17:31:10 +0000
Message-ID: <421480.c3046013364@nixpkgs.nixlore.dev>
In-Reply-To: <421480@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#issuecomment-3046013364
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`discoverTests` and `callTest`. This is at least the third time they come up after a seemingly innocuous change.
When the `runTest` migration is complete we'll finally get rid of that, but for now I'll try and find a workaround again.
