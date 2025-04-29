From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Tue, 29 Apr 2025 03:22:52 +0000
Message-ID: <400644.c2837333506@nixpkgs.nixlore.dev>
In-Reply-To: <400644@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#issuecomment-2837333506
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I take it back -- didn't think through all the rebuilds fixing `__darwinAllowLocalNetworking` syntax would cause. 

I re-limited this PR to only skipping the test -- the other fix will likely need to target staging.
