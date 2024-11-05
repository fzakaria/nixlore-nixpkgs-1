From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cargo-gra: init at 0.6.0; karlender: 0.9.2 -> 0.10.4, refactor
Date: Tue, 05 Nov 2024 16:13:58 +0000
Message-ID: <353793.r2416097727@nixpkgs.nixlore.dev>
In-Reply-To: <353793@nixpkgs.nixlore.dev>
References: <353793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353793#pullrequestreview-2416097727
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM, tested on x86_64-linux!

Maybe it would be easier to keep the cargo-gra init commit in this PR and close https://github.com/NixOS/nixpkgs/pull/353801?

Yesterday I also attempted to fix it in https://github.com/gepbird/nixpkgs/tree/karlender-fix-build but didn't have time to skip the problematic test and submit it.

I upstreamed this patch in https://gitlab.com/floers/calendar-stuff/karlender/-/merge_requests/43.

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
