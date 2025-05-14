From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: disable tesseract support
Date: Wed, 14 May 2025 11:23:00 +0000
Message-ID: <369368.c2879819292@nixpkgs.nixlore.dev>
In-Reply-To: <369368@nixpkgs.nixlore.dev>
References: <369368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369368#issuecomment-2879819292
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still looks good. I just re-tested the fix, it still works. LGTM

I will try to find some committers to review.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369368 --checkout commit`

---
### `x86_64-linux`
I just re-tested this, this is still a valid fix,

  :white_check_mark: 1 package built:

- k2pdfopt
