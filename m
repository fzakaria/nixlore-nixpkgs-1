From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sddm: allow running on wayland without xserver enabled
Date: Thu, 21 Mar 2024 19:41:42 +0000
Message-ID: <291913.c2013508591@nixpkgs.nixlore.dev>
In-Reply-To: <291913@nixpkgs.nixlore.dev>
References: <291913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291913#issuecomment-2013508591
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a bunch of fixes here so that at least the tests eval properly again: https://github.com/alois31/nixpkgs/tree/sddm-wayland-only

Edit: now with merge conflicts fixed too!
Edit: and now with an additional commit that makes things actually work without the X server enabled.
