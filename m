From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinymist: 0.11.15 -> 0.11.16
Date: Sun, 21 Jul 2024 15:48:32 +0000
Message-ID: <328756.c2241694050@nixpkgs.nixlore.dev>
In-Reply-To: <328756@nixpkgs.nixlore.dev>
References: <328756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328756#issuecomment-2241694050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bisected the failure to [this commit](https://github.com/Myriad-Dreamin/tinymist/commit/103e0f3b3e45e065090c53995c47e2c8129b6997), which makes sense.
I propose to simply skip this test.
