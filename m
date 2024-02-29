From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tcmalloc issue in older native source games
Date: Thu, 29 Feb 2024 12:46:34 +0000
Message-ID: <292139.c1971067536@nixpkgs.nixlore.dev>
In-Reply-To: <292139@nixpkgs.nixlore.dev>
References: <292139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292139#issuecomment-1971067536
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The log says

```
src/tcmalloc.cc:278] Attempt to free invalid pointer 0xa705af0
```

which indicates that you’re experiencing [this TF2 bug](https://github.com/ValveSoftware/Source-1-Games/issues/5043). Try [this workaround](https://github.com/ValveSoftware/Source-1-Games/issues/5043#issuecomment-1822019817).
