From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.3.3 -> 0.3.4
Date: Fri, 02 Aug 2024 22:52:49 +0000
Message-ID: <331817.c2266234074@nixpkgs.nixlore.dev>
In-Reply-To: <331817@nixpkgs.nixlore.dev>
References: <331817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331817#issuecomment-2266234074
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of the errors:

Sorry about that. We were missing `RUSTFLAGS = "--cfg tokio_unstable"`. It should be fine now.
