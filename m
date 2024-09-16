From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken egg updates
Date: Mon, 16 Sep 2024 21:23:32 +0000
Message-ID: <342360.c2354056633@nixpkgs.nixlore.dev>
In-Reply-To: <342360@nixpkgs.nixlore.dev>
References: <342360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342360#issuecomment-2354056633
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, but the commit summaries should be prefixed with a package name.  Previous update commits used `chickenPackages.chickenEggs`.

> By the way, what is it with the failing version number checks? E.g. coops-utils complains about coops being outdated and on version 0.0.0, but that is clearly not the case.

How do you repro this?
