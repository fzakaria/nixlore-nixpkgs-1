From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python312Packages.optree: 0.11.0 -> 0.12.1
Date: Fri, 13 Sep 2024 00:07:02 +0000
Message-ID: <341267.c2347437020@nixpkgs.nixlore.dev>
In-Reply-To: <341267@nixpkgs.nixlore.dev>
References: <341267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341267#issuecomment-2347437020
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Pandapip1, could you confirm this conforms to the criteria for backporting into stable releases?

> ✔️ Minor versions with new functionality, but no breaking changes

Seems like there are many dependencies and this doesn't have the security label.
