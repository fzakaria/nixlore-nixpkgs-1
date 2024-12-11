From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg: remove legacy DDX
Date: Wed, 11 Dec 2024 11:51:10 +0000
Message-ID: <344600.c2535740462@nixpkgs.nixlore.dev>
In-Reply-To: <344600@nixpkgs.nixlore.dev>
References: <344600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344600#issuecomment-2535740462
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely not until xserver is released with a version of modesetting that [implements tearfree](https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/1006#note_2251230). Even if the GPU-specific drivers are outdated the generic driver is still very subpar.
