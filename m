From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sun, 15 Jun 2025 16:32:28 +0000
Message-ID: <416719.c2974209445@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2974209445
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This map idea only really works if we don't take eval results into account for maintainer pings - but do so only based on changed files. However, this would cause bigger changes for package sets, see #417010.
