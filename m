From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/labeler.yml: automatically add backport label for PRs touching `ci/`
Date: Mon, 20 Jan 2025 11:20:34 +0000
Message-ID: <374921.c2602153976@nixpkgs.nixlore.dev>
In-Reply-To: <374921@nixpkgs.nixlore.dev>
References: <374921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374921#issuecomment-2602153976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not saying we need a new job - it could be a second step in the same job. So almost no overhead. But the action itself needs to run twice.

We do forget to backport those changes to CI regularly, so I think this is a **really good idea** here.
