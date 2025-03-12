From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/firefox: migrate to runTest
Date: Wed, 12 Mar 2025 22:06:03 +0000
Message-ID: <388774.c2719236161@nixpkgs.nixlore.dev>
In-Reply-To: <388774@nixpkgs.nixlore.dev>
References: <388774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388774#issuecomment-2719236161
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like 8ed2c5f96192addbf8e83dff1080df7ba2c15ca9 caused a minor eval failures for test. Proposed the fix as:
- https://github.com/NixOS/nixpkgs/pull/389369
