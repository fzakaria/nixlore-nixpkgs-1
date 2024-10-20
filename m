From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lisp-modules: mass updates - including new quicklisp dist
Date: Sun, 20 Oct 2024 23:26:07 +0000
Message-ID: <349892.c2425286232@nixpkgs.nixlore.dev>
In-Reply-To: <349892@nixpkgs.nixlore.dev>
References: <349892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349892#issuecomment-2425286232
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running these commands this is what was returned to me:
```
* (ql:quickload "cl-quil")
fatal error encoutered in SBCL pid 244308 tid 244308:
Control stack exausted while pseudo-atomic, fault 0x7f0f2b20fff8, PC: 0x44abb8
```
