From: "dne" <dne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: 2.4.59 -> 2.4.61
Date: Wed, 03 Jul 2024 15:42:11 +0000
Message-ID: <323805.c2206611639@nixpkgs.nixlore.dev>
In-Reply-To: <323805@nixpkgs.nixlore.dev>
References: <323805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323805#issuecomment-2206611639
X-GitHub-Login: dne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `apacheHttpd.tests.php` seems to be broken, the same test succeeds on the commit right before the change.

Apache released another update today (2.4.61) that fixes a regression that seems related to this test failure.
