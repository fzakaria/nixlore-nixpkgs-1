From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.distrax: 0.1.4 -> 0.1.5
Date: Tue, 21 Nov 2023 16:58:28 +0000
Message-ID: <268921.c1821309290@nixpkgs.nixlore.dev>
In-Reply-To: <268921@nixpkgs.nixlore.dev>
References: <268921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268921#issuecomment-1821309290
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to disable these three tests.

Done, and by looking at the "pattern", I also disabled the `with_jit` variant as well.
