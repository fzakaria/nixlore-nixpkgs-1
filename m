From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Wed, 27 Nov 2024 10:56:47 +0000
Message-ID: <350590.c2503565280@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2503565280
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I can reproduce with the `-bin` version. For me, when I run `nix run .#julia-bin` on current `master` branch, it fails as you describe. It also prints a couple interesting lines before the Julia splash image appears:

```
[ Info: Precompiling InteractiveUtils [b77e0a4c-d291-57a0-90e8-8db25a27a240] (cache misses: ocachefile invalid checksum (1), mismatched flags (1))
[ Info: Precompiling REPL [3fa0cd96-eef1-5676-8a61-b3b8758bbffb] (cache misses: wrong dep version loaded (1), mismatched flags (1))
```
