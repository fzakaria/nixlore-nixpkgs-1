From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] python311Packages.gssapi: disable tests on darwin
Date: Sat, 01 Jun 2024 12:39:44 +0000
Message-ID: <316413.c2143434724@nixpkgs.nixlore.dev>
In-Reply-To: <316413@nixpkgs.nixlore.dev>
References: <316413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316413#issuecomment-2143434724
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport, even though it contains mass rebuilds on darwin, is fine for the release branch for the reasons in https://github.com/NixOS/nixpkgs/pull/313666#issuecomment-2143432979. I guess I don't have to wait for it to evaluate again, as the result would be the same with #316311.
