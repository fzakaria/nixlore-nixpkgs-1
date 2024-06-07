From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cantata: 2.5.0 -> 3.2.0
Date: Fri, 07 Jun 2024 08:23:32 +0000
Message-ID: <317834.c2154342401@nixpkgs.nixlore.dev>
In-Reply-To: <317834@nixpkgs.nixlore.dev>
References: <317834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317834#issuecomment-2154342401
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg good call. are taglib1 apis implemented in taglib2 (backwards compatible) or should I create a new taglib2 package?

EDIT: nm looks like some calls were deprecated so I'll need to package it separately: https://github.com/taglib/taglib/blob/master/CHANGELOG.md
