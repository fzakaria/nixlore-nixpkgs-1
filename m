From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix case-hack appearing in store image
Date: Thu, 10 Oct 2024 07:55:30 +0000
Message-ID: <347636.r2359398708@nixpkgs.nixlore.dev>
In-Reply-To: <347636@nixpkgs.nixlore.dev>
References: <347636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347636#pullrequestreview-2359398708
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Technically incorrect if the store doesn't have the case hack (but won't be a problem, because who has real files with that in the name...)
- Would be nice to have a test, but it'd be unwieldy
- macOS doesn't technically need the case hack because the installer could have created a case sensitive volume. I believe Lix is experimenting with that, but this will take a while before the ecosystem adopts it (if we're even happy about it; probably?)

... so let's just fix it like this.
Thank you for figuring out a good solution!

Reviewed-by: roberth <roberth@users.noreply.github.com>
