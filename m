From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: 0.9.11 (linux), 0.9.10 (darwin) -> 0.9.12
Date: Mon, 09 Jun 2025 18:31:59 +0000
Message-ID: <414782.c2956608186@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782#issuecomment-2956608186
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s Do things work when you turn off SIP? Because it works for me now.

```
$ sudo csrutil status
System Integrity Protection status: disabled.

$ result/bin/faketime -f '@1980-01-01 00:00:00 x0.001' date
Tue Jan  1 00:00:00 HKT 1980
```

EDIT: If it's a SIP issue, at least this time the program isn't fundamentally flawed. 😅
