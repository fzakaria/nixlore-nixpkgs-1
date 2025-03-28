From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs-macport: 29.4 -> 30.1
Date: Fri, 28 Mar 2025 01:31:59 +0000
Message-ID: <393512.c2759942590@nixpkgs.nixlore.dev>
In-Reply-To: <393512@nixpkgs.nixlore.dev>
References: <393512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393512#issuecomment-2759942590
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 2 packages failed to build:
> * framac
> * vimacs

Both of these package appear to be broken for `aarch64-darwin` on master. I was able to reproduce the build failure on 65eda81.
