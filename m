From: "Libadoxon" <Libadoxon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't match case insensitive with `builtins.match`
Date: Sat, 11 May 2024 19:38:32 +0000
Message-ID: <310906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310906
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
You can't match case insensitive with `builtins.match`, I think nix uses ECMAScript regex which doesn't support pearl extensions like `(?i)`. In c++ you can pass additional arguments to `std::regex pattern()` to make it match case insensitive, for example:
```c++
std::regex pattern("Some Pattern", std::regex_constants::icase);
```
But to my knowledge you can't pass anything to `builtins.match` except for the pattern/expression

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310906
