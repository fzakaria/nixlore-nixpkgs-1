From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Sat, 01 Mar 2025 17:24:21 +0000
Message-ID: <386088.c2692328067@nixpkgs.nixlore.dev>
In-Reply-To: <386088@nixpkgs.nixlore.dev>
References: <386088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386088#issuecomment-2692328067
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ diffoscope /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source
--- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source
+++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source
│   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests
├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests
│ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt
│ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt
│ │ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests
│ │ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests
│ │ │ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests/tools
│ │ │ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests/tools
│ │ │ │ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests/tools/third_party
│ │ │ │ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests/tools/third_party
│ │ │ │ │ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests/tools/third_party/attrs
│ │ │ │ │ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests/tools/third_party/attrs
│ │ │ │ │ │ │   --- /nix/store/mzgw1hnv0waqgxb6pkk2l297q0qdwqv5-source/tests/wpt/tests/tools/third_party/attrs/.git_archival.txt
│ │ │ │ │ │ ├── +++ /nix/store/1jsxam1g9ln3v3h33a9anmzc0a9n2a03-source/tests/wpt/tests/tools/third_party/attrs/.git_archival.txt
│ │ │ │ │ │ │ @@ -1,4 +1,4 @@
│ │ │ │ │ │ │  node: 0065e63190dba501d23c16759a2a1ea1e8f15cd8
│ │ │ │ │ │ │  node-date: 2025-02-27T20:02:58Z
│ │ │ │ │ │ │  describe-name: selectors-v0.21.0-14925-g0065e63190dba
│ │ │ │ │ │ │ -ref-names: HEAD -> main
│ │ │ │ │ │ │ +ref-names: 
│ │ │ │ │ │ │ ├── stat {}
│ │ │ │ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │ -  Size: 157       	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ │ │ │ +  Size: 145       	Blocks: 8          IO Block: 4096   regular file
│ │ │ │ │ │ │ │  Device: 0,37	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │ │ │ │  
│ │ │ │ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
