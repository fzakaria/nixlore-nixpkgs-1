From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opentelemetry-collector: validate config
Date: Tue, 03 Jun 2025 13:17:52 +0000
Message-ID: <392701.r2892323658@nixpkgs.nixlore.dev>
In-Reply-To: <392701@nixpkgs.nixlore.dev>
References: <392701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392701#pullrequestreview-2892323658
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

lgtm, some cursory testing looks like the *isStorePath* default works nicely.
The tests are currently broken on *master*, but when they're fixed this PR passes properly, I'll send a separate PR for fixing the tests shortly (#413597).

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
