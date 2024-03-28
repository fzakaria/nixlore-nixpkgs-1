From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Avoid top-level `with ...;` in the Python packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 04:01:39 +0000
Message-ID: <299278.c2024354687@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278#issuecomment-2024354687
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm going to abandon this rather than try to amend these. I don't have a tool-assisted approach to reducing the scope of `with` statements by moving them "lower" to cover the places where those symbols were used.

As I noted in the PR headmatter:

> I really wish to use callPackage style dependency injection for these Python packages, rather than the style I've used in this PR. I don't know how to do that refactor, however.
