From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] uboot 2023.10, timeout handling, tests
Date: Sat, 21 Oct 2023 18:58:28 +0000
Message-ID: <261775.c1773894665@nixpkgs.nixlore.dev>
In-Reply-To: <261775@nixpkgs.nixlore.dev>
References: <261775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261775#issuecomment-1773894665
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My main reason for using `fetchpatch` would be make it easy to find exactly where the patch came from.

Out of curiosity is there a way to find a corresponding git commit hash from patchwork page? Maybe I'm just missing something but I was looking for it by matching a commit message with git log (also how do I know if it was already commited to the tree or not, I'm new to patchwork with only a bit of mailing list workflows experience). Anyway I'll switch both to fetchpatch and add commit hash into the comment.
