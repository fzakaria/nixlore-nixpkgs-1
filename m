From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: allow disabling the rest of X11
Date: Wed, 10 Apr 2024 13:43:05 +0000
Message-ID: <303114.c2047583689@nixpkgs.nixlore.dev>
In-Reply-To: <303114@nixpkgs.nixlore.dev>
References: <303114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303114#issuecomment-2047583689
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why add a new option instead of simply using `services.xserver.enable`?
