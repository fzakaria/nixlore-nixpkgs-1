From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: add baseline release
Date: Tue, 28 May 2024 14:56:36 +0000
Message-ID: <313760.r2083072120@nixpkgs.nixlore.dev>
In-Reply-To: <313760@nixpkgs.nixlore.dev>
References: <313760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313760#pullrequestreview-2083072120
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally looks good with 1 change.

I probably would lean towards separate attributes in all-pacakges rather than the passthru option as it's more visible in the search.
