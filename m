From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Tue, 26 Nov 2024 01:40:45 +0000
Message-ID: <358063.c2499396801@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2499396801
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Executing unittestCheckPhase
...
>        > ValueError: NSInvalidArgumentException - -[__NSCFType pointSize]: unrecognized selector sent to instance 0x6000030886c0
>        For full logs, run 'nix log /nix/store/jly4z1v62y7sa210g29nlr5nqmm7m0gs-python3.12-pyobjc-core-10.3.1.drv'.
> ```

I couldn't reproduce, but have also found a way to run the unittests properly without removing a bunch of the test files. Please try again, with the sandbox off.
