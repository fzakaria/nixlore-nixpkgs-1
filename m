From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: 2025.87 -> 2025.88
Date: Sun, 11 May 2025 06:26:58 +0000
Message-ID: <405108.c2869532120@nixpkgs.nixlore.dev>
In-Reply-To: <405108@nixpkgs.nixlore.dev>
References: <405108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405108#issuecomment-2869532120
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-47203.

Tested, works:

```
$ /result/bin/dbclient  -V
Dropbear v2025.88
```

Running `./result/bin/dbclient -i ~/.ssh/id_dropbear host` works too.
