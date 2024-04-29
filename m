From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peergos: 0.14.1 -> 0.17.0
Date: Mon, 29 Apr 2024 13:51:42 +0000
Message-ID: <305596.c2082815317@nixpkgs.nixlore.dev>
In-Reply-To: <305596@nixpkgs.nixlore.dev>
References: <305596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305596#issuecomment-2082815317
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. **Minor** considerations:
- Include release note in the commit.
- There is usually a line break between `version` and `src`. (Think of it as sort of 'different phases'.)
- [Optional] Order attrs in alphabetical order (whenever possible).
