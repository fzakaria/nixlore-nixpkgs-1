From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pulsar-client: deduplicate derivation, update
Date: Thu, 29 May 2025 18:01:35 +0000
Message-ID: <411870.c2920166068@nixpkgs.nixlore.dev>
In-Reply-To: <411870@nixpkgs.nixlore.dev>
References: <411870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411870#issuecomment-2920166068
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This creates a conundrum: the `functions` option wants `apache-bookkeeper-client` but it (and the rest of apache bookkeeper) aren't in nixpkgs.

You can comment `apache-bookkeeper-client` out for now.
