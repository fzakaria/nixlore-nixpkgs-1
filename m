From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Thu, 01 Aug 2024 09:03:01 +0000
Message-ID: <328350.c2262480829@nixpkgs.nixlore.dev>
In-Reply-To: <328350@nixpkgs.nixlore.dev>
References: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350#issuecomment-2262480829
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed by https://github.com/NixOS/nixpkgs/pull/324888, yay!, so closing.

Yay!

Technically it was commit 9eae9c20350ad5b133bdfd63d27a2029a5734a79 that fixed the build failure (by skipping the broken test). We should revert that hotfix now that diffoscope is updated.
