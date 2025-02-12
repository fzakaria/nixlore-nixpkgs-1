From: "JoaquinTrinanes" <JoaquinTrinanes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: add nushell-integration test
Date: Wed, 12 Feb 2025 13:38:29 +0000
Message-ID: <381384.c2653741184@nixpkgs.nixlore.dev>
In-Reply-To: <381384@nixpkgs.nixlore.dev>
References: <381384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381384#issuecomment-2653741184
X-GitHub-Login: JoaquinTrinanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think breaking config changes are reason enough to prevent the package from being updated. The package is functional and works as expected with (hopefully) documented breaking changes. We'd also be blocked on zoxide releasing a fix and that fix being released on nixpkgs.

I feel like this kind of test should be added by users to their own config if they want to. I'd suggest adding it in `home-manager` but the package version isn't guaranteed there 😅
