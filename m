From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/prowlarr: check for folder existence
Date: Sun, 07 Jan 2024 00:08:31 +0000
Message-ID: <277501.c1879886307@nixpkgs.nixlore.dev>
In-Reply-To: <277501@nixpkgs.nixlore.dev>
References: <277501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277501#issuecomment-1879886307
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid I don't quite get how this could fix the linked issue. This improves the tests with further checks that prowlarr is functioning as expected, but does not change anything about the module itself?

If this test passes consistently, either the issue is gone, or it is not reproduced in the test. The issue is inconsistent even in real deployments, as noted in the comments in #155475 .
