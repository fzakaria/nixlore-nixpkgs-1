From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Sat, 02 Nov 2024 15:37:56 +0000
Message-ID: <352298.c2453025860@nixpkgs.nixlore.dev>
In-Reply-To: <352298@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#issuecomment-2453025860
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch does not apply clearly on less-668:

```
> Running phase: patchPhase
> applying patch /nix/store/yi1pbixylac1d2ncqla5mkvxys20h8xr-8fff6c56bfc833528b31ebdaee871f65fbe342b1.patch
> patching file NEWS
> Hunk #1 succeeded at 42 with fuzz 2 (offset -18 lines).
> patching file configure.ac
> patching file version.c
> Hunk #1 FAILED at 1036.
> 1 out of 1 hunk FAILED -- saving rejects to file version.c.rej
```

If maintaining patch backport is preferred, I'll leave it for other skilled people than me.
