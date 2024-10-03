From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 03 Oct 2024 12:22:18 +0000
Message-ID: <332699.c2391283987@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#issuecomment-2391283987
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the module has reached a good state to be merged as a first iteration as its components' core functionality has been successfully tested, which can be verified by running:

```sh
nix run .#nixosTests.taler.basic.driver
```

This is the first time I handle a big PR like this on a non-personal level so I apologize if this has been hard to review. On that note, I'd appreciate any pointers or suggestions on how I can improve this going forward.
