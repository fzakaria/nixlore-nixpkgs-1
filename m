From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: arandr
Date: Fri, 28 Mar 2025 22:37:35 +0000
Message-ID: <383869.c2762740010@nixpkgs.nixlore.dev>
In-Reply-To: <383869@nixpkgs.nixlore.dev>
References: <383869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383869#issuecomment-2762740010
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @raboof please could you guide me on how to build from gitlab and point me to the right direction. I used fetchgit with the ssh and hash, which I learnt from a publication in nixos discourse channel,  but returned empty directory. I then passed it the http and it supplied me with a sha. However, it still refused to build. Returning invalid object:

...
  > fatal: Not a valid object name
       > Unrecognized git object type:
       > Unable to checkout refs/tags/sha256-nQtfOKAnWKsy2DmvtRGJa4+Y9uGgX41BeHpd9m4d9YA= from https://gitlab.com/arandr/arandr.git.
       For full logs, run 'nix-store -l /nix/store/zv56aca037q66ai8bhd0qcsa83kxhsas-arandr.drv'.

Please I need direction or point me to the right resource so I can compare the gitlab result with the tar ball build on the repo to know where the timestamp issue might be coming from.

Thanks
