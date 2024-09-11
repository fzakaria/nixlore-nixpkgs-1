From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Wed, 11 Sep 2024 00:52:59 +0000
Message-ID: <341043.c2342408671@nixpkgs.nixlore.dev>
In-Reply-To: <341043@nixpkgs.nixlore.dev>
References: <341043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341043#issuecomment-2342408671
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a bit of manual bi-secting it looks like commit c4f9868fa12e739f7ab3a5a40c705e3f58e318bc might the culprit.
The one before (in the sense of `git log`) 17aec19b9a03a646da4341fcf2e0a3672970f663 works.

However, it does not really look super-related.
