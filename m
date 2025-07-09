From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: Add commit conventions for reverts
Date: Wed, 09 Jul 2025 10:44:40 +0000
Message-ID: <422793.c3052148023@nixpkgs.nixlore.dev>
In-Reply-To: <422793@nixpkgs.nixlore.dev>
References: <422793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422793#issuecomment-3052148023
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an example of a triple-revert 692a57e61d8e960a0163140eaec831158edb051b if any of you have been curious.

```
Revert "Reapply "pkgs/top-level: make package sets composable""

This reverts commit d2faa1bbca1b1e4962ce7373c5b0879e5b12cef2.
```
