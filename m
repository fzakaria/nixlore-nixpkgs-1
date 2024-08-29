From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 04:07:15 +0000
Message-ID: <336454.c2316673520@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2316673520
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`src.rev` does not have the problems of `version` here.

> It's not just that they're fragile. Linking to the changelog for a single version is less useful (and arguably less correct) than linking to the full changelog.

I think it’s more incorrect and misleading to show “future” changes that are not in the package version being looked up.
