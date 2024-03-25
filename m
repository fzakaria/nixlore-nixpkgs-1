From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Mon, 25 Mar 2024 16:11:58 +0000
Message-ID: <291913.r1958176423@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#pullrequestreview-1958176423
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The ofborg failure looks unrelated. `plasma5` and `plasma6` tests build, `gnome` and `xfce` evaluate without warnings (did not try a build). My system configuration works too. Thank you for the great work (which turned out to be quite a bit more than initially anticipated due to the breakage)!

Reviewed-by: alois31 <alois31@users.noreply.github.com>
