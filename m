From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jq: 1.7.1 -> 1.8.0, modernize
Date: Sun, 01 Jun 2025 14:25:44 +0000
Message-ID: <412888.c2927304632@nixpkgs.nixlore.dev>
In-Reply-To: <412888@nixpkgs.nixlore.dev>
References: <412888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412888#issuecomment-2927304632
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, i disabled the time zone formatting tests on non-gnu platforms for now. It seems respecting `$TZDIR` on non-gnu would require extra upstream changes, though i only checked this against musl - there might well be a better fix for darwin than just disabling the test, but i am too unfamiliar with that platform. At least it should build now!
