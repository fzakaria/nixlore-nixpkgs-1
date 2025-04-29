From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: disable test_httprettish_httpx_session on darwin
Date: Tue, 29 Apr 2025 13:31:56 +0000
Message-ID: <400644.c2838934863@nixpkgs.nixlore.dev>
In-Reply-To: <400644@nixpkgs.nixlore.dev>
References: <400644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400644#issuecomment-2838934863
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed the test passed in previous version. Requesting a revert for the bump while we explore what broke it in upstream: https://github.com/NixOS/nixpkgs/pull/402824
