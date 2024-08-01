From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Thu, 01 Aug 2024 09:15:20 +0000
Message-ID: <328350.c2262536079@nixpkgs.nixlore.dev>
In-Reply-To: <328350@nixpkgs.nixlore.dev>
References: <328350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328350#issuecomment-2262536079
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Technically it was commit [9eae9c2](https://github.com/NixOS/nixpkgs/commit/9eae9c20350ad5b133bdfd63d27a2029a5734a79) that fixed the build failure (by skipping the broken test). We should revert that hotfix now that diffoscope is updated.

Reverting hotfix: https://github.com/NixOS/nixpkgs/pull/331487.
