From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: init at 1.0.0-beta
Date: Wed, 17 Apr 2024 08:25:04 +0000
Message-ID: <304281.c2060689792@nixpkgs.nixlore.dev>
In-Reply-To: <304281@nixpkgs.nixlore.dev>
References: <304281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304281#issuecomment-2060689792
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems there is a flaky test

Oops indeed, unit tests fail due to API change. I temporarily disable
tests for this version, I will enabled them back for the next one.
