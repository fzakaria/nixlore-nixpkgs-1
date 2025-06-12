From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Thu, 12 Jun 2025 20:25:35 +0000
Message-ID: <355847.c2968067049@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2968067049
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through the whole issue and checked all the comments. We have the following open items:

> [ ]  Eval NixOS options

Tracked in #416241 now.

> [ ]  (Optional) Rebuilding selected packages for Linux/macOS

Since ofborg is still running, we won't need to focus on actually *building* in GHA right now.

> Adding [#409482 (comment)](https://github.com/NixOS/nixpkgs/pull/409482#issuecomment-2902173831) to the list so it's not forgotten. I guess I'll fix it at some point.

Tracked in #416240 now.

---

Since we have achieved our goal of replacing many parts of OfBorg with GHA and this ticket has become mostly a dump for many unrelated CI issues, I'll close it now.

Please create separate issues for anything else that comes up with CI.
