From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip-nondeterminism: doesn't work without setting the type
Date: Mon, 17 Feb 2025 17:46:32 +0000
Message-ID: <382824.c2663779221@nixpkgs.nixlore.dev>
In-Reply-To: <382824@nixpkgs.nixlore.dev>
References: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824#issuecomment-2663779221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ file deadnix-main.zip
deadnix-main.zip: Zip archive data, at least v1.0 to extract, compression method=store
$ file test.zip
test.zip: xBase (0x50) MDX, creation-date 75-3-4, update-date 00-3-1, 28/0 tags * 11, 1st tag ""
```

https://salsa.debian.org/reproducible-builds/strip-nondeterminism/-/blob/master/lib/File/StripNondeterminism.pm?ref_type=heads#L109
