From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.4.11 -> 2.5.0
Date: Tue, 31 Dec 2024 11:29:59 +0000
Message-ID: <369210.c2566369135@nixpkgs.nixlore.dev>
In-Reply-To: <369210@nixpkgs.nixlore.dev>
References: <369210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369210#issuecomment-2566369135
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think keeping an older SBCL for a pin medium-term is fine. I think it is nice to have sbcl.pkgs.stumpwm working for `withPackages`. 

I think it is fine not to have direct profile-installation support which would need other stuff too (hooks for various scenarios). TeXLive also strips a common path prefix and it's fine.

We do have non-quicklisp stuff in `sbcl.pkgs` anyway.
