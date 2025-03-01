From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Sat, 01 Mar 2025 17:31:37 +0000
Message-ID: <386088.c2692330797@nixpkgs.nixlore.dev>
In-Reply-To: <386088@nixpkgs.nixlore.dev>
References: <386088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386088#issuecomment-2692330797
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on when the commit is pulled it has a ref-name or not. That is why it works for me at update time, but stops working later, when new commits land upstream.

```
$ cat /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests/tools/third_party/attrs/.git_archival.txt
node: 0065e63190dba501d23c16759a2a1ea1e8f15cd8
node-date: 2025-02-27T20:02:58Z
describe-name: selectors-v0.21.0-14925-g0065e63190dba
ref-names: HEAD -> main

$ cat /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests/tools/third_party/attrs/.git_archival.txt
node: 0065e63190dba501d23c16759a2a1ea1e8f15cd8
node-date: 2025-02-27T20:02:58Z
describe-name: selectors-v0.21.0-14925-g0065e63190dba
ref-names: 
```
