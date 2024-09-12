From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 18:02:51 +0000
Message-ID: <341237.c2346925288@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2346925288
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a legit problem here, and I only had minor questions about this change:

- prefix vs. suffix?
- do we definitely need to set the install prefix?

```
export CHICKEN_INSTALL_REPOSITORY=$HOME/.local/chicken/eggs
export CHICKEN_REPOSITORY_PATH=$HOME/.local/chicken/eggs
```

Should we make these defaults and attempt to make `chicken-install` work out of the box?  The default paths will never be writeable in nix.

In any case it looks like this PR is abandoned, so I'll just leave this here for reference.
