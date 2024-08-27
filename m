From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vim-language-server on darwin
Date: Tue, 27 Aug 2024 15:45:49 +0000
Message-ID: <337666.c2312922846@nixpkgs.nixlore.dev>
In-Reply-To: <337666@nixpkgs.nixlore.dev>
References: <337666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337666#issuecomment-2312922846
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm it seems you are using a commit later then current `nixpkgs-unstable`...

```
git fetch origin nixpkgs-unstable
git rev-list --count $(git rev-parse origin/nixpkgs-unstable)..0fb7bd719437b1e35b38a692015e9fdabd98a30e
```

I'm not sure if I can help, I don't have much time nor a Darwin machine to debug this. Sorry. Will be happy to review fixes though.
