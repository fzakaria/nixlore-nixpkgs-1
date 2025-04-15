From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hawkeye: use `finalAttrs` pattern; fix typo
Date: Tue, 15 Apr 2025 14:20:23 +0000
Message-ID: <398841.c2805371276@nixpkgs.nixlore.dev>
In-Reply-To: <398841@nixpkgs.nixlore.dev>
References: <398841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398841#issuecomment-2805371276
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doggfoodd you're basing on master, so I would:
> 
> ```
> git reset --soft master
> git reset
> git add -p # then pick what to commit
> git commit -s
> # repeat the two above until everything is committed as wanted
> git push --force-with-lease
> ```

`git reset --soft master` leaves me with 47955 changed files and I don't know how to recover from there
