From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: disable tests that fail on x86_64 && aarch64
Date: Wed, 09 Oct 2024 14:17:37 +0000
Message-ID: <347071.c2402478941@nixpkgs.nixlore.dev>
In-Reply-To: <347071@nixpkgs.nixlore.dev>
References: <347071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347071#issuecomment-2402478941
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that reply in the upstream issue suggests disabling specific test cases might not be a reliable way to avoid these build failures. I think it might be the case that all tests might be flaky because of the way we run them so there might be more random failures waiting to happen https://github.com/duckdb/duckdb/issues/14294#issuecomment-2402439265
