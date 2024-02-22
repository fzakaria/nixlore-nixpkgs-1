From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfive: update outdated version string
Date: Thu, 22 Feb 2024 07:38:37 +0000
Message-ID: <290574.c1958866170@nixpkgs.nixlore.dev>
In-Reply-To: <290574@nixpkgs.nixlore.dev>
References: <290574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290574#issuecomment-1958866170
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add an update script so that doesn't happen in the future?
> 
> ```nix
> passthru.updateScript = unstableGitUpdater { };
> ```

Done, tested locally and it works! That said, it doesn't currently seem to conform to the naming standard (it does not prefix a `0-`), but it's still nice.
