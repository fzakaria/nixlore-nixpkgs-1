From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Fri, 19 Apr 2024 01:18:21 +0000
Message-ID: <304868.c2065574582@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-2065574582
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codebam Could you please try playing with `extraPkgs` argument of the folding at home nix package (defined at https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/misc/foldingathome/client.nix#L13C3-L13C12) to see whether explicitly adding `libstdc++` in there solves the problem? If yes then it could be added to FHS packages. Sadly I don't have AMD-capable OpenCL so cannot test the suggestion myself.

Notifying real maintainer in the meantime @zimbatm.
