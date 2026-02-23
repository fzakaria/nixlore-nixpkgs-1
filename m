From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docopts: install shell helper script
Date: Mon, 23 Feb 2026 17:06:41 +0000
Message-ID: <379864.c3946056033@nixpkgs.nixlore.dev>
In-Reply-To: <379864@nixpkgs.nixlore.dev>
References: <379864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379864#issuecomment-3946056033
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bit of research, I found there's a [reason why resholve is still Python 2](https://github.com/oils-for-unix/oils/issues/79) and it doesn't bother me as much now. I'd accept both a resholve-based solution or patching `docopt.sh`, also see nixpkgs/issues/479927.
