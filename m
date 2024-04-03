From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: Fix outdated Cargo.lock file
Date: Wed, 03 Apr 2024 00:52:34 +0000
Message-ID: <300659.c2033350955@nixpkgs.nixlore.dev>
In-Reply-To: <300659@nixpkgs.nixlore.dev>
References: <300659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300659#issuecomment-2033350955
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the failure I had was due to 
failures:
       >     actors::indexer::tests::test_indexer_triggers_commit_on_timeout
       >

maybe we can just skip it in a future PR.
