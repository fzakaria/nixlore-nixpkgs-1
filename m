From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: update outdated version string
Date: Thu, 22 Feb 2024 06:42:50 +0000
Message-ID: <290574.r1895038662@nixpkgs.nixlore.dev>
In-Reply-To: <290574@nixpkgs.nixlore.dev>
References: <290574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290574#pullrequestreview-1895038662
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Maybe add an update script so that doesn't happen in the future?

```nix
passthru.updateScript = unstableGitUpdater { };
```

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
