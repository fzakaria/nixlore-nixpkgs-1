From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: fix build on darwin
Date: Wed, 07 Aug 2024 14:35:25 +0000
Message-ID: <332983.c2273629957@nixpkgs.nixlore.dev>
In-Reply-To: <332983@nixpkgs.nixlore.dev>
References: <332983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332983#issuecomment-2273629957
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, in postInstall:
```
openmpi> substituteStream() in derivation openmpi-5.0.3: ERROR: pattern compiler=g++ doesn't match anything in file '/nix/store/4xcjjj5zghf6rb9cx2bb0k9f6m4k5wra-openmpi-5.0.3/share/openmpi/mpic++-wrapper-data.txt'
