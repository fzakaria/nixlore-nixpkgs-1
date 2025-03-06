From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firefox-{devedition, beta}-unwrapped
Date: Thu, 06 Mar 2025 21:12:41 +0000
Message-ID: <387606.c2704952956@nixpkgs.nixlore.dev>
In-Reply-To: <387606@nixpkgs.nixlore.dev>
References: <387606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387606#issuecomment-2704952956
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken devedition, as well. https://hydra.nixos.org/build/291797256

```bash
In file included from Unified_cpp_intl_lwbrk0.cpp:11:
/build/firefox-135.0/intl/lwbrk/LineBreaker.cpp:461:17: error: static assertion failed due to requirement 'U_LB_COUNT == std::size(sUnicodeLineBreakToClass)': Gecko vs ICU LineBreak class mismatch
  461 |   static_assert(U_LB_COUNT == std::size(sUnicodeLineBreakToClass),
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/firefox-135.0/intl/lwbrk/LineBreaker.cpp:461:28: note: expression evaluates to '43 == 48'
  461 |   static_assert(U_LB_COUNT == std::size(sUnicodeLineBreakToClass),
      |                 ~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
