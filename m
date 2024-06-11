From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: 2019.1.1 -> 2023.1
Date: Tue, 11 Jun 2024 08:58:27 +0000
Message-ID: <276280.c2160170625@nixpkgs.nixlore.dev>
In-Reply-To: <276280@nixpkgs.nixlore.dev>
References: <276280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276280#issuecomment-2160170625
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 276280` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gargoyle
```
In file included from /build/source/garglk/main.cpp:25:
/build/source/garglk/garglk.h:383:22: error: 'uint8_t' is not a member of 'std'; did you mean 'wint_t'?
  383 |     std::vector<std::uint8_t> &at(int number);
      |                      ^~~~~~~
      |                      wint_t
/build/source/garglk/garglk.h:383:29: error: template argument 1 is invalid
  383 |     std::vector<std::uint8_t> &at(int number);
      |                             ^
/build/source/garglk/garglk.h:383:29: error: template argument 2 is invalid
/build/source/garglk/garglk.h:386:63: error: 'uint8_t' is not a member of 'std'; did you mean 'wint_t'?
  386 |     std::unordered_map<int, nonstd::optional<std::vector<std::uint8_t>>> m_bleeps = {
      |                                                               ^~~~~~~
      |                                                               wint_t
/build/source/garglk/garglk.h:386:63: error: template argument 1 is invalid
/build/source/garglk/garglk.h:386:63: error: template argument 2 is invalid
/build/source/garglk/garglk.h:386:70: error: template argument 1 is invalid
  386 |     std::unordered_map<int, nonstd::optional<std::vector<std::uint8_t>>> m_bleeps = {
      |                                                                      ^~
/build/source/garglk/garglk.h:386:72: error: template argument 2 is invalid
  386 |     std::unordered_map<int, nonstd::optional<std::vector<std::uint8_t>>> m_bleeps = {
      |                                                                        ^
/build/source/garglk/garglk.h:386:72: error: template argument 5 is invalid
/build/source/garglk/garglk.h:389:5: error: cannot convert '<brace-enclosed initializer list>' to 'int' in initialization
  389 |     };
      |     ^
```
