From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: a fetchpatch* that can handle mbox files
Date: Wed, 23 Apr 2025 00:13:22 +0000
Message-ID: <400905.c2822756091@nixpkgs.nixlore.dev>
In-Reply-To: <400905@nixpkgs.nixlore.dev>
References: <400905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400905#issuecomment-2822756091
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this can be handled in general with [b4](https://b4.docs.kernel.org/en/latest/) (in `decode`). Here's an example: https://gist.github.com/al3xtjames/a9aff722b7ddf8c79d6ce4ca85c11eaa

It should work for this case after removing the `gzip -dc` in `decodeMbox`.
