From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: add libusb-compat-0_1 dependency
Date: Sat, 17 Aug 2024 14:04:22 +0000
Message-ID: <335354.c2294869025@nixpkgs.nixlore.dev>
In-Reply-To: <335354@nixpkgs.nixlore.dev>
References: <335354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335354#issuecomment-2294869025
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add this part of the PR message:

> For some programmers, avrdude displays the following error: avrdude error: avrdude was compiled without usb support. > According to this StackOverflow question [1], this is due to libusb-0.1 being missing during compilation. This pull request adds this missing library.
> 
> [1] https://stackoverflow.com/questions/69636608/beyond-linux-from-scratch-avrdude-was-compiled-without-usb-support

to the commit message? That way we have the rationale for the patch in git.
