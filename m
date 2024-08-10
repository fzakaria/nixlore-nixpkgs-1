From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: mention nixf-tidy in contributing guide
Date: Sat, 10 Aug 2024 15:52:18 +0000
Message-ID: <332695.c2282192322@nixpkgs.nixlore.dev>
In-Reply-To: <332695@nixpkgs.nixlore.dev>
References: <332695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332695#issuecomment-2282192322
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @flokli,

> That's already make it much simpler to run locally IMHO.

JSON output of nixf-tidy is a not *human-readable* format. When I wrote the first line of nixf-tidy, I just imaging it will be invoked by some automated scripts.

> run locally

If the goal is to "reproduce the result" then the best approach is using the language server. It is the most straightforward way to reproduce fancy UI around the tooling and then people get instant feedback after fixing the issue.

Rendering texts / CLI / TUI on terminal mostly reinventing the wheel of editors (e.g. nvim).
