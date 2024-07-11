From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: enable fbdev when available
Date: Thu, 11 Jul 2024 03:12:31 +0000
Message-ID: <324921.r2170814622@nixpkgs.nixlore.dev>
In-Reply-To: <324921@nixpkgs.nixlore.dev>
References: <324921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324921#pullrequestreview-2170814622
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have this kernel parameter set for a while and can confirm that this fixes wayland compositors on nvidia cards. There is still the flickering issue but this will only be fixed with linux-drm-syncobj-v1 being implemented in all compositors.

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
