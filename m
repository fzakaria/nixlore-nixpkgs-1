From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.woob
Date: Wed, 23 Apr 2025 21:48:31 +0000
Message-ID: <399969.c2825572030@nixpkgs.nixlore.dev>
In-Reply-To: <399969@nixpkgs.nixlore.dev>
References: <399969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399969#issuecomment-2825572030
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the linked PR, @NickCao [pointed out](https://github.com/NixOS/nixpkgs/pull/400983#issuecomment-2825476469) that we can just add `rich` to the `pythonRelaxDeps` list. I tried this out locally and it does fix the build. I'll open a PR against woob with this fix applied.
