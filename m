From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineWow64Packages.unstableFull: 9.12 -> 9.13
Date: Tue, 16 Jul 2024 02:15:30 +0000
Message-ID: <327371.c2229871455@nixpkgs.nixlore.dev>
In-Reply-To: <327371@nixpkgs.nixlore.dev>
References: <327371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327371#issuecomment-2229871455
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t include wine-staging, but wine-staging 9.13 fails to build for me.

```
1 out of 4 hunks FAILED -- saving rejects to file dlls/advapi32/tests/security.c.rej
[PATCH] ERR: Textual patch did not apply, aborting.
Failed to apply patch server-Stored_ACLs/0004-server-Temporarily-store-the-full-security-descripto.patch
```
