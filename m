From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 03:14:41 +0000
Message-ID: <279879.r1812335056@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#pullrequestreview-1812335056
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan of introducing libraries, that upstream hasn't touched in 7–10 years, that also show lack of compat with recent Python and common libraries like pyyaml.
