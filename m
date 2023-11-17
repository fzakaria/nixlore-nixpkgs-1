From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hledger-utils
Date: Fri, 17 Nov 2023 09:14:12 +0000
Message-ID: <267682.c1816006529@nixpkgs.nixlore.dev>
In-Reply-To: <267682@nixpkgs.nixlore.dev>
References: <267682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267682#issuecomment-1816006529
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Must I make a new release/tag for this? Does nixpkgs require only shipping tagged releases? Feels wrong to make a tagged release without any feature change, just infrastructure stuff.

If you ask me, having a release that fixes compatibility with one of the dependencies is a valid cause for a release. It's just a maintenance release, with no major features.

But if you don't want that, I think the best thing for nixpkgs would be to apply only that patch/commit on top of the current release.
