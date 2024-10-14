From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qpakman: init at unstable-2024-03-07
Date: Mon, 14 Oct 2024 02:51:44 +0000
Message-ID: <301876.r2365210710@nixpkgs.nixlore.dev>
In-Reply-To: <301876@nixpkgs.nixlore.dev>
References: <301876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301876#pullrequestreview-2365210710
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still LGTM overall, but the commits need to be squashed, and the squashed commit message should follow the CONTRIBUTING.md specification. There _can_ be multiple commits in a single PR, but there shouldn't be redundant commits (e.g. adding something then changing it immediately after, or adding something and reverting it.) I hate to be picky, but it's just part of the conventions.
