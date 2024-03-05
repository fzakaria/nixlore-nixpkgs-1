From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_akkoma:_3.10.4_=E2=86=92_3.11.0?=
Date: Tue, 05 Mar 2024 09:06:24 +0000
Message-ID: <291553.c1978271548@nixpkgs.nixlore.dev>
In-Reply-To: <291553@nixpkgs.nixlore.dev>
References: <291553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291553#issuecomment-1978271548
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on aarch64-linux and everything is working fine!
> 
> Unrelated but is it still necessary to keep the pname as "pleroma" because of mixRelease? I tried changing it to "akkoma", the service is starting fine and things seem to behave normal.

In the past it was necessary, because `pname` was required to be consistent with the Mix application name. If everything is working fine now, I would support changing it to `akkoma`.

While we are at it, how would you feel about renaming the `pleroma_ctl` wrapper to `akkoma_ctl`?

If I remember correctly, there was also an issue running Pleroma and Akkoma on the same host because of a naming conflict. @yayayayaka ran into that issue a while ago.
