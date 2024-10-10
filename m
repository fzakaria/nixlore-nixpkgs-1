From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-task: 3.38.0 -> 3.39.2
Date: Thu, 10 Oct 2024 12:46:10 +0000
Message-ID: <347340.c2404993365@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340#issuecomment-2404993365
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```

error: builder for '/nix/store/ax5di1cill14lmvbaksdldhvxbp7l8y7-go-task-3.39.2-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/w611p6wgzs5x0zvs68w6yzxzlv6kkdnq-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/y5jgbbdi3jwpaidyq3yf9cn8spf0507q-fix-ldflags-version.patch
       > patching file internal/version/version.go
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file internal/version/version.go.rej
       For full logs, run 'nix log /nix/store/ax5di1cill14lmvbaksdldhvxbp7l8y7-go-task-3.39.2-go-modules.drv'.
```

Just bumped nixos unstable in my flake, and I am getting this build error.
