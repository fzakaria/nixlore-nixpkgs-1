From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] temurin-bin: add version 25 (early access)
Date: Thu, 17 Jul 2025 22:07:40 +0000
Message-ID: <368598.c3085668192@nixpkgs.nixlore.dev>
In-Reply-To: <368598@nixpkgs.nixlore.dev>
References: <368598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368598#issuecomment-3085668192
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after some discussion my plan is to continue this work. ~~I will break out the non-EA related changes to a new PR and submit that.~~ I will also create a new PR for 25-EA and try to keep it up-to-date for testing. I realize that the Nix JDK team probably won't want to merge this until JDK 25 is GA.

**Update:** I looked at `generate-sources.py` and the changes to it in the update. I also discovered that Adoptium _does provide_ an API that returns the EA packages.

So I now think the best first step would be to refactor `generate-sources.py` a little so that it can find both GA and EA releases.
