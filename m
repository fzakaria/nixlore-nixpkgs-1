From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: 2024.12.0 -> 2025.1.2
Date: Mon, 10 Feb 2025 18:54:27 +0000
Message-ID: <378937.c2648951699@nixpkgs.nixlore.dev>
In-Reply-To: <378937@nixpkgs.nixlore.dev>
References: <378937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378937#issuecomment-2648951699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not related to this PR, the test itself is broken on [f14a17a](https://github.com/NixOS/nixpkgs/commit/f14a17ad45870dbaca282396cfcafb5ef6c99f88); see https://github.com/NixOS/nixpkgs/runs/36596559562

It *is* related. That failure is a different error and flaky.
@ofborg build bitwarden-cli bitwarden-cli.passthru.tests
