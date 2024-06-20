From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.137.6 -> 0.141.2
Date: Thu, 20 Jun 2024 15:10:27 +0000
Message-ID: <317564.c2180944839@nixpkgs.nixlore.dev>
In-Reply-To: <317564@nixpkgs.nixlore.dev>
References: <317564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317564#issuecomment-2180944839
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Thanks for your work here! The last commit (54cd884573122520ce8cd7d097389728a1ae918e) doesn't compile for me, though, because linking fails with:

```
  = note: collect2: fatal error: cannot find 'ld'
          compilation terminated.
```

This is on Linux x86-64.
