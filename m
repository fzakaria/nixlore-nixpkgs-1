From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Mon, 18 Dec 2023 15:27:42 +0000
Message-ID: <269042.c1860812618@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-1860812618
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this. I get the same hashes when running `swiftpm2nix` in the local copy of the [Swift-MesonLSP](https://github.com/JCWasmx86/Swift-MesonLSP) repository at the [v3.1.3](https://github.com/JCWasmx86/Swift-MesonLSP/releases/tag/v3.1.3) tag. To check the package build, I did the following:

```bash
git checkout swiftpm
git checkout -b swift-mesonlsp-merge
git cherry-pick swift-mesonlsp
nix build -Lv --rebuild .#swift-mesonlsp
```
