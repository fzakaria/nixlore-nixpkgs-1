From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: akkuPackages.chez-srfi on darwin
Date: Fri, 08 Nov 2024 16:27:29 +0000
Message-ID: <354530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354530
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4aa36568d413aca0ea84a1684d2d46f55dbabad7/pkgs/tools/package-management/akku/deps.toml#L2509-L2517

I think this is fixed upstream, in arcfide/chez-srfi#91

Log output:

Preamble
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
[[32minfo[0m] Solving dependencies...
[[32minfo[0m] Wrote Akku.lock
[[32minfo[0m] Installing the current project
[[32minfo[0m] Writing .akku/list
[[32minfo[0m] Installing .akku/bin/activate
[[32minfo[0m] Installing .akku/bin/activate.fish
[[32minfo[0m] Installing .akku/env
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Running test: tests/lazy.sps
Running test: tests/vectors.sps
Done.
Running test: tests/regexp.sps

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("y")
=>
("y")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

#f
=>
#f
;; correct

'("fooxbarfbar" "fooxbarf" "bar")
=>
("fooxbarfbar" "fooxbarf" "bar")
;; correct

'("abcd" "abcd")
=>
("abcd" "abcd")
;; correct

'("abcdc" (("ab") ("cd")) "cd")
=>
("abcdc" (("ab") ("cd")) "cd")
;; correct

"ab"
=>
"ab"
;; correct

"cd"
=>
"cd"
;; correct

'("1:45:02-2:06:13")
=>
("1:45:02-2:06:13")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

#f
=>
#f
;; correct

#f
=>
#f
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

#f
=>
#f
;; correct

#f
=>
#f
;; correct

'("\nabc\n" "abc")
=>
("\nabc\n" "abc")
;; correct

#f
=>
#f
;; correct

#f
=>
#f
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

'("ababc" "abab")
=>
("ababc" "abab")
;; correct

#f
=>
#f
;; correct

#f
=>
#f
;; correct

'("  abc  " "abc")
=>
("  abc  " "abc")
;; correct

#f
=>
#f
;; correct

#f
=>
#f
;; correct

'("abc  " "abc")
=>
("abc  " "abc")
;; correct

'("abc  " "")
=>
("abc  " "")
;; correct

'("<em>Hello World</em>" "em>Hello World</em")
=>
("<em>Hello World</em>" "em>Hello World</em")
;; correct

'("<em>Hello World</em>" "em")
=>
("<em>Hello World</em>" "em")
;; correct

'("foo")
=>
("foo")
;; correct

#f
=>
#f
;; correct

'("foo")
=>
("foo")
;; correct

'("beef")
=>
("beef")
;; correct

'("12345beef" "beef")
=>
("12345beef" "beef")
;; correct

'("555" "867" "5309")
=>
("555" "867" "5309")
;; correct

'("555" "5309")
=>
("555" "5309")
;; correct

'("12345BeeF" "BeeF")
=>
("12345BeeF" "BeeF")
;; correct

#f
=>
#f
;; correct

'("abcD")
=>
("abcD")
;; correct

'("σζ")
=>
("σζ")
;; correct

'("Σ")
=>
("Σ")
;; correct

'("ǅ")
=>
("ǅ")
;; correct

'("σζǅ")
=>
("σζǅ")
;; correct

'("кириллица")
=>
("кириллица")
;; correct

#f
=>
#f
;; correct

'("кириллица")
=>
("кириллица")
;; correct

'("１２３４５")
=>
("１２３４５")
;; correct

#f
=>
#f
;; correct

'("한")
=>
("한")
;; correct

'("글")
=>
("글")
;; correct

'("한")
=>
("한")
;; correct

#f
=>
#f
;; correct

'("123" "456" "789")
=>
("123" "456" "789")
;; correct

'("123" "456" "789")
=>
("123" "456" "789")
;; correct

'("abc" "def" "ghi" "")
=>
("abc" "def" "ghi" "")
;; correct

'("abc" "def" "ghi" "")
=>
("abc" "def" "ghi" "")
;; correct

'("a" "b")
=>
("a" "b")
;; correct

'("a" "" "b")
=>
("a" "" "b")
;; correct

'("a" "" "b" "")
=>
("a" "" "b" "")
;; correct

'("")
=>
("")
;; correct

'("abc" "123" "def" "456" "ghi")
=>
("abc" "123" "def" "456" "ghi")
;; correct

'("abc" "123" "def" "456" "ghi" "789")
=>
("abc" "123" "def" "456" "ghi" "789")
;; correct

'("한" "글")
=>
("한" "글")
;; correct

"abc def"
=>
"abc def"
;; correct

"  abc-abc"
=>
"  abc-abc"
;; correct

"  abc-  abc"
=>
"  abc-  abc"
;; correct

"-abc \t\n d ef  "
=>
"-abc \t\n d ef  "
;; correct

"-abc \t\n d ef  "
=>
"-abc \t\n d ef  "
;; correct

"  abc-d ef  "
=>
"  abc-d ef  "
;; correct

"  abc \t\n d-ef  "
=>
"  abc \t\n d-ef  "
;; correct

"  abc \t\n d ef-"
=>
"  abc \t\n d ef-"
;; correct

"  abc \t\n d ef  "
=>
"  abc \t\n d ef  "
;; correct

" abc d ef "
=>
" abc d ef "
;; correct
Running test: tests/rec.sps
3628800
Running test: tests/fixnums.sps
%%%% Starting test fixnums
# of expected passes      141
```
```console
Running test: tests/os-environment-variables.sps
Exception in get-environment-variables: currently unsupoorted on ~s with irritant tarm64osx
```
I've commented on the upstream PR to ask about a new release. The upstream repository is about two years and 25 commits ahead of the source used by nixpkgs; if there's no release, would it be possible to switch to the github source?

(I assume @konst-aa is the best person to tag.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354530
