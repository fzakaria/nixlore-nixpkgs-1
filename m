From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Mon, 10 Feb 2025 18:41:28 +0000
Message-ID: <380960.c2648923278@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960#issuecomment-2648923278
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test failed on my machine:

Since we disallow downloading content from the internet during build, it seems we'd have to disable this particular test, just like we disable already a test that with this update, shouldn't be disabled :) (See comment there linking to upstream issue).
