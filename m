From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_25: 25.4 -> 25.5
Date: Mon, 14 Oct 2024 11:58:07 +0000
Message-ID: <342890.c2411008826@nixpkgs.nixlore.dev>
In-Reply-To: <342890@nixpkgs.nixlore.dev>
References: <342890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342890#issuecomment-2411008826
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval [fails with](https://gist.github.com/GrahamcOfBorg/f74b457ce691b3d2d91b74070b5a3135):
```
nix-env did not evaluate cleanly:
 ["trace: evaluation warning: lib.replaceChars is a deprecated alias of lib.replaceStrings."]
```

Not sure if it's a problem related to this PR.
