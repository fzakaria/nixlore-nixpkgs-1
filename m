From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.discloud.discloud: init 2.21.2
Date: Thu, 25 Apr 2024 16:05:05 +0000
Message-ID: <306549.c2077650924@nixpkgs.nixlore.dev>
In-Reply-To: <306549@nixpkgs.nixlore.dev>
References: <306549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306549#issuecomment-2077650924
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code that adds yourself as a maintainer (globally) should be a separate commit.
The vscode extension code should be a single commit.
This matters when managing the maintainer lifecycle. (Removing yourself as maintainer should not implicate in the removal of package, for example.)
By keeping it separate, it's possible to revert the commit that added yourself as maintainer later.
