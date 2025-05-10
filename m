From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] poppler: 24.02.0 -> 25.05.0
Date: Sat, 10 May 2025 08:10:57 +0000
Message-ID: <405646.c2868621314@nixpkgs.nixlore.dev>
In-Reply-To: <405646@nixpkgs.nixlore.dev>
References: <405646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405646#issuecomment-2868621314
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should the poppler update move to the end, for bisectability?

I guess that depends on whether the new versions of the dependees can also be built (and do work) with poppler 24.02.0 and on whether their previous versions can be built (and do work) with poppler 25.05.0.
