From: "meirisoda" <meirisoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM: Can't login into plasma wayland sessions / sddm-helper exited with 1
Date: Sun, 11 Feb 2024 07:57:43 +0000
Message-ID: <287646.c1937463678@nixpkgs.nixlore.dev>
In-Reply-To: <287646@nixpkgs.nixlore.dev>
References: <287646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287646#issuecomment-1937463678
X-GitHub-Login: meirisoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched `services.xserver.displayManager.sddm` over to `lightdm` and that also does not let me log in. 
It skips the greeter altogether and stops at `reached target Graphical Interface`.
