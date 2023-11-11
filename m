From: "skovati" <skovati@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Sat, 11 Nov 2023 16:22:24 +0000
Message-ID: <266592.c1806857173@nixpkgs.nixlore.dev>
In-Reply-To: <266592@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#issuecomment-1806857173
X-GitHub-Login: skovati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically the currently packaged fork _is_ somewhat maintained, but they don't cut versioned releases anymore, which doesn't make it a clear cut answer as to which codebase should be _the_ package.

If we keep it as a separate package, I could also update the existing `rtl-sdr` fork to point to the latest commit on master, giving us up to date packages of both codebases.

If we overwrote `rtl-sdr` with the osmocom upstream, would we need to retest all the other SDR packages that depend on it?

@markuskowa
