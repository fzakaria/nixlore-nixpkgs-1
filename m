From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Tue, 13 Aug 2024 18:04:51 +0000
Message-ID: <333314.c2286827277@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#issuecomment-2286827277
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I OK now it is more clear what is the aarch64-linux error:

```
The following tests FAILED:
         66 - ProxQP::dense: test primal infeasibility solving (Failed)
Errors while running CTest
```

@nim65s perhaps could you make an effort to disable that test on `aarch64-linux`?
