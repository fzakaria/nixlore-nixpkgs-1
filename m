From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2024b -> 2025a
Date: Mon, 20 Jan 2025 21:58:39 +0000
Message-ID: <374725.c2603281145@nixpkgs.nixlore.dev>
In-Reply-To: <374725@nixpkgs.nixlore.dev>
References: <374725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374725#issuecomment-2603281145
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came here because of this PostgreSQL mailing list thread: https://www.postgresql.org/message-id/flat/Z46inkznCxesvDEb%40msg.df7cb.de

This makes me assume.. that our postgresql packages must be broken after this update, failing the tests.

Currently building.... finished. Yes, the build fails. We'll need to apply [this patch](https://github.com/postgres/postgres/commit/60c513f8fa17b83878bc2267b4d1e77dccd38cea). I can do that tomorrow, if nobody beats me to it. @ma27

Since this happened the last time as well (#342026), I wonder whether we can add postgresql as a passthru test for tzdata and make sure to test this for new releases?
