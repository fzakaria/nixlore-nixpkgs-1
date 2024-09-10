From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_nixVersions.nix=5F2=5F24:_2.24.5_=E2=86=92_2.24?= =?utf-8?q?.6,_nixVersions.latest:_nix=5F2=5F23_=E2=86=92_nix=5F2=5F24?=
Date: Tue, 10 Sep 2024 14:36:42 +0000
Message-ID: <341007.c2341034220@nixpkgs.nixlore.dev>
In-Reply-To: <341007@nixpkgs.nixlore.dev>
References: <341007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341007#issuecomment-2341034220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The odd thing it only fails in the nix build on x86_64-darwin, but not outside:

```
nix-x86_64-darwin> src/libutil/args.hh:116:17: error: no type named 'path' in namespace 'std::filesystem'; did you mean 'Path'?
nix-x86_64-darwin>         Handler(std::filesystem::path * dest)
nix-x86_64-darwin>                 ^~~~~~~~~~~~~~~~~~~~~
nix-x86_64-darwin>                 Path
```
