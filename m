From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pastebinit: 1.6.2 -> 1.7.1
Date: Wed, 21 May 2025 08:37:37 +0000
Message-ID: <409212.c2897099369@nixpkgs.nixlore.dev>
In-Reply-To: <409212@nixpkgs.nixlore.dev>
References: <409212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409212#issuecomment-2897099369
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this upgrade appears to break pasting to dpaste (which still works fine on v1.6.2):

```
$ echo "hoi" | pastebinit
Failed to contact the server: HTTP Error 400: Bad Request
```

This might be an upstream issue and not an issue with the package, but perhaps a reason to hold back the update...
