From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] termscp: enable tests, new apple sdk, refactor
Date: Fri, 15 Nov 2024 01:21:30 +0000
Message-ID: <355503.c2477760484@nixpkgs.nixlore.dev>
In-Reply-To: <355503@nixpkgs.nixlore.dev>
References: <355503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355503#issuecomment-2477760484
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2 tests failures on darwin (from ofborg)

 system::watcher::test::should_poll_file_removed
       >     system::watcher::test::should_poll_file_update

would you mind just disabling them (at least for darwin) ?
