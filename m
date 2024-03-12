From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't login as Admin to MediaWiki
Date: Tue, 12 Mar 2024 06:59:28 +0000
Message-ID: <290618.c1990908645@nixpkgs.nixlore.dev>
In-Reply-To: <290618@nixpkgs.nixlore.dev>
References: <290618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290618#issuecomment-1990908645
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I tested the exact same configuration, but added channel **21.11 as nixpkgs2111**, tested that old package

    services.mediawiki.package = nixpkgs2111.mediawiki;

Attempt to login with user **admin** password **correcthorsebatterystaple**

Same result as OP. No difference, can't login.
