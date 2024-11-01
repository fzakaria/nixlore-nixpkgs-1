From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Fri, 01 Nov 2024 09:40:24 +0000
Message-ID: <272838.c2451598080@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2451598080
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @zeuner. Where are you at on this PR ? If I can do anything to help, please feel free to reach out. I can run test builds pretty easily if needed :)
> 
> Thanks once again for tackling this very important work.

After 2.14 building and running here, I'm at this point more focused on the subsequent updates for TF.

Would you be able to compute the deps hash for CUDA-enabled `aarch64-linux`? It should be visible in a hash mismatch error message when building for that platform.

AFAIR, @SomeoneSerge might have a change to be included.

Also, any reviewing is of course appreciated.
