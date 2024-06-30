From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Imhex run failure.
Date: Sun, 30 Jun 2024 00:30:20 +0000
Message-ID: <309532.c2198385882@nixpkgs.nixlore.dev>
In-Reply-To: <309532@nixpkgs.nixlore.dev>
References: <309532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309532#issuecomment-2198385882
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still crashes on imhex 1.35.3, which I more or less expected.
```
[20:29:05] [FATAL] [main | Main]               ImHex crashed during initial setup!
Error: Received signal 'SIGSEGV' (11)
[20:29:05] [FATAL] [main | Main]               Printing stacktrace using implementation 'execinfo'
[20:29:05] [FATAL] [main | Main]                 (imhex) | hex::stacktrace::getStackTrace()
[20:29:05] [FATAL] [main | Main]                 (imhex) | hex::crash::handleCrash(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char>> const&)
[20:29:05] [FATAL] [main | Main]                 (imhex) | ??
[20:29:05] [FATAL] [main | Main]                 (imhex) | ??
[20:29:05] [FATAL] [main | Main]                 (libc.so.6) | ??
```
