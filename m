From: "solidsnakedev" <solidsnakedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.0.21 -> 1.0.22
Date: Tue, 16 Jan 2024 00:27:18 +0000
Message-ID: <279993.c1892906080@nixpkgs.nixlore.dev>
In-Reply-To: <279993@nixpkgs.nixlore.dev>
References: <279993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279993#issuecomment-1892906080
X-GitHub-Login: solidsnakedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any plans to support darwin?
I'm currently having this issue 
```
𝝺 nix shell nixpkgs#bun
error: builder for '/nix/store/bb4ks97gwwqb5g7jrg9as9jk5khrn6aa-bun-1.0.22.drv' failed with exit code 132;
       last 10 log lines:
       > source root is bun-darwin-x64
       > setting SOURCE_DATE_EPOCH to timestamp 1704847338 of file bun-darwin-x64/bun
       > Running phase: patchPhase
       > Running phase: installPhase
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-bun-1.0.22.drv-0/ in /nix/store/nllyk35z1dndlz287l8ccakqnqwfb1xv-bun-1.0.22...
       > patching script interpreter paths in /nix/store/nllyk35z1dndlz287l8ccakqnqwfb1xv-bun-1.0.22
       > rewriting symlink /nix/store/nllyk35z1dndlz287l8ccakqnqwfb1xv-bun-1.0.22/bin/bunx to be relative to /nix/store/nllyk35z1dndlz287l8ccakqnqwfb1xv-bun-1.0.22
       > Running phase: postPatchelf
       > /nix/store/9vw6bkrj94vyalq9ijbyira8gykya7kl-stdenv-darwin/setup: line 1568: 38160 Illegal instruction: 4  SHELL="bash" $out/bin/bun completions $completions_dir
       For full logs, run 'nix log /nix/store/bb4ks97gwwqb5g7jrg9as9jk5khrn6aa-bun-1.0.22.drv'.
```
