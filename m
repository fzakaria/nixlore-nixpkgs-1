From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.5 -> 0.10.0
Date: Thu, 16 May 2024 22:19:50 +0000
Message-ID: <311047.c2116299277@nixpkgs.nixlore.dev>
In-Reply-To: <311047@nixpkgs.nixlore.dev>
References: <311047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311047#issuecomment-2116299277
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but since dependencies are now in `deps.txt` (and not in `CMakeList.txt`) the update script doesn't work as is
And I have to update the regex as well (wish me luck 🤣)

Edit: done, now I'm having a bad time building https://github.com/tree-sitter-grammars/tree-sitter-markdown because there is no `src/parser.c` since there are actually 2 parsers in that repo ><
Will make a draft PR so people can contribute there

Edit: PR #312312 should be ready for review
