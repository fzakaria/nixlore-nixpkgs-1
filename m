From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-leap
Date: Mon, 21 Apr 2025 19:49:15 +0000
Message-ID: <400513.c2819365436@nixpkgs.nixlore.dev>
In-Reply-To: <400513@nixpkgs.nixlore.dev>
References: <400513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400513#issuecomment-2819365436
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this is related to Input Leap itself. I think it's to do with the Qt6 package in Nixpkgs.

Judging from other instances of similar compilation errors, this appears to be a Qt 6.9 incompatibility, which appears to have to be fixed for every application separately, see e.g. https://github.com/NixOS/nixpkgs/pull/400297 or https://github.com/NixOS/nixpkgs/pull/399446.
