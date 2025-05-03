From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytestCheckHook: fix Bash heredoc EOF outside subshell
Date: Sat, 03 May 2025 18:41:17 +0000
Message-ID: <403973.c2848753505@nixpkgs.nixlore.dev>
In-Reply-To: <403973@nixpkgs.nixlore.dev>
References: <403973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403973#issuecomment-2848753505
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for the record, `zsh` behaves as expected:
```
% cat <(cat <<EOF)
foo
EOF

foo: command not found
EOF: command not found
```
