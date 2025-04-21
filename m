From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: input-leap
Date: Mon, 21 Apr 2025 16:16:10 +0000
Message-ID: <400513.c2818921940@nixpkgs.nixlore.dev>
In-Reply-To: <400513@nixpkgs.nixlore.dev>
References: <400513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400513#issuecomment-2818921940
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is related to Input Leap itself. I think it's to do with the Qt6 package in Nixpkgs.

There's #353774, but that one is only reproducible at runtime.

Voting to close this issue as invalid, and propose opening a new issue to track the Qt6 package input.
