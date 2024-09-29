From: "tangowithfoxtrot" <tangowithfoxtrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bws: 0.4.0 -> 1.0.0
Date: Sun, 29 Sep 2024 01:13:20 +0000
Message-ID: <345210.c2381046503@nixpkgs.nixlore.dev>
In-Reply-To: <345210@nixpkgs.nixlore.dev>
References: <345210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345210#issuecomment-2381046503
X-GitHub-Login: tangowithfoxtrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building without the `Cargo.lock` file, but I got an error:

```sh
       > ERROR: The Cargo.lock contains git dependencies
       >
       > This is currently not supported in the fixed-output derivation fetcher.
       > Use cargoLock.lockFile / importCargoLock instead.
```

so I updated it instead.
