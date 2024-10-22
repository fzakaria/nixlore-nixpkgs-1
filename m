From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ripgrep-all
Date: Tue, 22 Oct 2024 09:57:36 +0000
Message-ID: <350367.c2428834249@nixpkgs.nixlore.dev>
In-Reply-To: <350367@nixpkgs.nixlore.dev>
References: <350367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350367#issuecomment-2428834249
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is a Darwin exclusive issue - ripgrep-all builds fine on x86_64 and aarch64 Linux.
