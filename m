From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-vscode.cpptools fails with Error: EROFS: read-only file system, chmod
Date: Mon, 13 May 2024 18:40:45 +0000
Message-ID: <311425.c2108554236@nixpkgs.nixlore.dev>
In-Reply-To: <311425@nixpkgs.nixlore.dev>
References: <311425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311425#issuecomment-2108554236
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if that libc.so should be 0555 instead of 0444.
