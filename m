From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 3.36.3 -> 3.38.0
Date: Sun, 30 Jun 2024 05:23:48 +0000
Message-ID: <321558.c2198437961@nixpkgs.nixlore.dev>
In-Reply-To: <321558@nixpkgs.nixlore.dev>
References: <321558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321558#issuecomment-2198437961
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check out the aarch64-linux vm test failure

Thanks,
I see

```
machine # [  913.289282] systemd[1]: Finished Cleanup of Temporary Directories.
error: building of '/nix/store/fi2i8vf3jqpvzniyqjsfcxb1jmh7i5z3-vm-test-run-qgis.drv^out' from .drv file timed out after 3600 seconds
```

but I don't have any aarch64-linux to test it and debug.
