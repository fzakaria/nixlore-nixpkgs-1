From: "rekado" <rekado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sat, 10 Feb 2024 09:23:43 +0000
Message-ID: <282184.c1936950849@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1936950849
X-GitHub-Login: rekado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the Guix version (there is only a source version) is here: https://github.com/guix-science/guix-science-nonfree/blob/master/guix-science-nonfree/packages/machine-learning.scm#L216
It works fine with CUDA.

The definition of the CUDA-less version that it references is here:
https://github.com/guix-science/guix-science/blob/master/guix-science/packages/python.scm#L548

Maybe there's an obvious difference somewhere in the arguments.
