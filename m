From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.deepsparse: init at 1.8.0
Date: Sat, 11 May 2024 22:58:42 +0000
Message-ID: <287857.c2106051327@nixpkgs.nixlore.dev>
In-Reply-To: <287857@nixpkgs.nixlore.dev>
References: <287857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287857#issuecomment-2106051327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still fails because the `arch.bin` binary does not end up at the expected place.
I have to further investigate this.

```
OSError: Neural Magic: Encountered exception while trying to read arch.bin: [Errno 2] No such file or directory: '/nix/store/0yn347ndjx195zyphjnm0ix7lg8207br-python3.11-deepsparse-1.7.1/lib/python3.11/site-packages/deepsparse/arch.bin'
```
