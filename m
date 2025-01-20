From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 11:02:39 +0000
Message-ID: <374921.c2602113347@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2602113347
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If an additional action on each PR is needed then i'm in favor of just not doing it and closing this PR. Barely any PRs touch the CI setup, and the [current action usage is already massive](https://github.com/NixOS/nixpkgs/actions/metrics/usage) since eval was moved from ofborg.
