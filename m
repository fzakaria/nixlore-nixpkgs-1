From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reddit-tui: init at 0.3.4
Date: Thu, 17 Apr 2025 10:17:10 +0000
Message-ID: <397162.c2812421003@nixpkgs.nixlore.dev>
In-Reply-To: <397162@nixpkgs.nixlore.dev>
References: <397162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397162#issuecomment-2812421003
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I does not work in the checkPhase since its an integration test. Should I not test it in the passthru.tests atleast?
Edit: The test did work locally in an external fixed output derivation as it requires network connectivity.
