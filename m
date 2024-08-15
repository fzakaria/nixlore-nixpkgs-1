From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: 0.9.0 -> 0.9.1
Date: Thu, 15 Aug 2024 18:04:24 +0000
Message-ID: <333507.c2291872201@nixpkgs.nixlore.dev>
In-Reply-To: <333507@nixpkgs.nixlore.dev>
References: <333507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333507#issuecomment-2291872201
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't had the opportunity to try it yet.

Is there a reason behind deactivating these tests, specifically, @onny?

From when I looked into the build and test problems, they were caused by the system being short on RAM.
Looking at the latest build for 0.9.0, it appears that a lot more tests failed: https://hydra.nixos.org/build/269088992/log
