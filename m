From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Avoid top-level `with ...;` in several packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 03:55:46 +0000
Message-ID: <299284.c2024350731@nixpkgs.nixlore.dev>
In-Reply-To: <299284@nixpkgs.nixlore.dev>
References: <299284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299284#issuecomment-2024350731
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk, I will note this message from the PR headmatter:

> I really wish to use callPackage style dependency injection for the two Python packages here, rather than the style I've used in this PR. I don't know how to do that refactor, however.

If you do know how to pull that off, _that's_ the better PR.
