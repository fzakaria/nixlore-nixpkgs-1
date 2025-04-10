From: "LazyStability" <LazyStability@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] yaziPlugins: init
Date: Thu, 10 Apr 2025 00:40:15 +0000
Message-ID: <396196.c2791269342@nixpkgs.nixlore.dev>
In-Reply-To: <396196@nixpkgs.nixlore.dev>
References: <396196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396196#issuecomment-2791269342
X-GitHub-Login: LazyStability
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the shell parameter extension in line 28 is incorrect. It would need to be `${GITHUB_TOKEN:-}` instead of `"${GITHUB_TOKEN:-u ":$GITHUB_TOKEN"}"`
