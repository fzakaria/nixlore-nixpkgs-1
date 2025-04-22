From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sentry-sdk: disable tests on darwin
Date: Tue, 22 Apr 2025 15:34:24 +0000
Message-ID: <400868.c2821719007@nixpkgs.nixlore.dev>
In-Reply-To: <400868@nixpkgs.nixlore.dev>
References: <400868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400868#issuecomment-2821719007
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In all likelihood the tests are flaky. They're using small timeouts to verify something started/stopped.
> 
> That being said, what I meant is: `disable failing tests on darwin` would be the preferred commit message.

Ups, gotcha
