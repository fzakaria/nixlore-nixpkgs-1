From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Fri, 09 Aug 2024 19:14:27 +0000
Message-ID: <332229.c2278586979@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2278586979
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure what to do here - I still cannot make this work:

```
 ~/code/nixpkgs  add-darwin-support-google-chrome
❯ nix build .#google-chrome --impure --rebuild

 ~/code/nixpkgs  add-darwin-support-google-chrome                                                                                                ❌127
❯ ./result/bin/google-chrome-stable
./result/bin/google-chrome-stable: line 1042: /nix/store/1vgw377741i15sq8z97shln7k62awwks-google-chrome-127.0.6533.88/share/google/chrome/google-chrome: cannot execute: required file not found
```

I've tried removing the result and rebuilding, but I always end up with the same error :/
