From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: enable wayland support
Date: Tue, 02 Jul 2024 13:19:35 +0000
Message-ID: <324031.r2153785670@nixpkgs.nixlore.dev>
In-Reply-To: <324031@nixpkgs.nixlore.dev>
References: <324031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324031#pullrequestreview-2153785670
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM + working on NixOS. Tested on kwin_wayland and SwayWM, tested with WAYLAND_DISPLAY= unset to test XWayland and DISPLAY= unset to test native Wayland, both working on both WMs. Build is already broken on Darwin, so not tested on Darwin (though the diff is pretty obviously safe.)

Reviewed-by: jchv <jchv@users.noreply.github.com>
