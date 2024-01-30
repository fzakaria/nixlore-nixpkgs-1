From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2023.02.27.00 -> 2024.01.29.00
Date: Tue, 30 Jan 2024 00:40:29 +0000
Message-ID: <282958.c1915840113@nixpkgs.nixlore.dev>
In-Reply-To: <282958@nixpkgs.nixlore.dev>
References: <282958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282958#issuecomment-1915840113
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`passthru.tests` WFM on macos 12 x86_64 & nixos x86_64. Some more packages could do with having their tests enabled but this has cascaded out of control enough.

Hope all the `apple_sdk_11_0` switching doesn't cause problems, but it seems necessary for all folly-based libs.
