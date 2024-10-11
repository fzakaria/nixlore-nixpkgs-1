From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torch cannot initialize CUDA
Date: Fri, 11 Oct 2024 11:21:30 +0000
Message-ID: <278976.c2407202808@nixpkgs.nixlore.dev>
In-Reply-To: <278976@nixpkgs.nixlore.dev>
References: <278976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278976#issuecomment-2407202808
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have the same issue after I put machine to sleep and wake it up. After rebooting it seems to be fine again.

@Raikiri it might look like similar symptoms but not necessarily the same cause. Could you please open a new issue, attach `strace` and `LD_DEBUG` outputs, results of running `nix run -f "<nixpkgs>" cudaPackages.saxpy` and `nvidia-smi`, etc as per previous comments? Thank you. EDIT: I guess, we'll need to compare what happens before and after sleep; also maybe let's have a look at `dmesg`?
