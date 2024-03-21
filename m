From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.7.1 -> 0.8.0
Date: Thu, 21 Mar 2024 03:04:31 +0000
Message-ID: <290442.c2011102949@nixpkgs.nixlore.dev>
In-Reply-To: <290442@nixpkgs.nixlore.dev>
References: <290442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290442#issuecomment-2011102949
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think about adding auto-update to this package?
> 
> ```
> passthru.updateScript = nix-update-script {};
> ```

As far as I know, `cue` can be auto-updated. Also, packages built with `buildGoModule` can be auto-updated even without `passthru.updateScript`.
