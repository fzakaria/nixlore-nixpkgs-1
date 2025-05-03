From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.qrcode: 8.0 -> 8.2
Date: Sat, 03 May 2025 09:34:03 +0000
Message-ID: <403126.c2848541132@nixpkgs.nixlore.dev>
In-Reply-To: <403126@nixpkgs.nixlore.dev>
References: <403126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403126#issuecomment-2848541132
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding 129 packages now, but at least weblate fails to build:
```
       > Checking runtime dependencies for weblate-5.11.1-py3-none-any.whl
       >   - qrcode<8.2,>=7.4.1 not satisfied by version 8.2
```
Other errors don't seem to be related. 3 hours ago, weblate 5.11.3 was released, and the new qrcode dependency is now apparently `>=7.4.1,<8.3`. I'll send a separate PR for weblate.
