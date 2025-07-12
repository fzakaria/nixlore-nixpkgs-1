From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mocket: fix __darwinAllowLocalNetworking attr name
Date: Sat, 12 Jul 2025 17:11:51 +0000
Message-ID: <402825.c3065880960@nixpkgs.nixlore.dev>
In-Reply-To: <402825@nixpkgs.nixlore.dev>
References: <402825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402825#issuecomment-3065880960
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: unclear if we shouldn't just remove it since apparently it never worked and we still were able to build.

Maybe some of the explicitly disabled tests can be re-enabled when fixing it?
