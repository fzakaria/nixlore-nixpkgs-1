From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.spacy: cleanup, mark as broken
Date: Mon, 21 Apr 2025 12:27:50 +0000
Message-ID: <400518.c2818316894@nixpkgs.nixlore.dev>
In-Reply-To: <400518@nixpkgs.nixlore.dev>
References: <400518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400518#issuecomment-2818316894
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we refactoring things that we can't even test because they are broken?

I wanted to simply mark it as broken. But I took this opportunity to do some cleanup.
These modifications are only cosmetic and will not affect how the package builds.
