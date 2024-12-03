From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python312Packages.triton` build failure on x86_64-linux as of `6369dcd1`
Date: Tue, 03 Dec 2024 01:34:04 +0000
Message-ID: <361276.c2513346082@nixpkgs.nixlore.dev>
In-Reply-To: <361276@nixpkgs.nixlore.dev>
References: <361276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361276#issuecomment-2513346082
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
junji-hashimoto@nixos:~/git/nixpkgs]$ uname -a
Linux nixos 6.6.33 #1-NixOS SMP PREEMPT_DYNAMIC Wed Jun 12 09:13:03 UTC 2024 x86_64 GNU/Linux

[junji-hashimoto@nixos:~/git/nixpkgs]$ git rev-parse HEAD
6369dcd1327af7e075dd1b3d57eb8d67aecae88f

[junji-hashimoto@nixos:~/git/nixpkgs]$ nix-build -A python312Packages.triton ./default.nix
/nix/store/bkg5gkkwb8pvhyjknsisdn8pzbizdlb1-python3.12-triton-3.1.0

```
In my environment, it does not fail.
