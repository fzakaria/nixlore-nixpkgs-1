From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbytesize: fix unreproducible builds by compiling .pyc files in the build phase
Date: Wed, 02 Apr 2025 16:16:17 +0000
Message-ID: <395486.c2773094218@nixpkgs.nixlore.dev>
In-Reply-To: <395486@nixpkgs.nixlore.dev>
References: <395486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395486#issuecomment-2773094218
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to list the contents of the output in a postBuild step but it still same No such file or directory. I can't seem to figure out why this is happening yet

I guess moving the results to `$out` is done in one of the `install` phases. If you're feeling adventurous you could stick a 'find .' or 'find ..' in the `postBuild` phase to understand better what's going on - but if you'd prefer to merge as-is then that's OK with me as well :)
