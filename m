From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: reduce closure from 166M to 153M
Date: Wed, 16 Jul 2025 18:54:16 +0000
Message-ID: <425553.c3079898597@nixpkgs.nixlore.dev>
In-Reply-To: <425553@nixpkgs.nixlore.dev>
References: <425553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425553#issuecomment-3079898597
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth figured out a better way to reduce the closure (even more) in https://github.com/hercules-ci/hercules-ci-agent/commit/a6c3e2304397fc7b21c5c53cd8ecb0a1aea82e64, so let's use that once it's ready.
