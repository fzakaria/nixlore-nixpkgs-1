From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: AMD GPU fails after firmware update
Date: Fri, 20 Jun 2025 15:18:35 +0000
Message-ID: <418212.c2992010200@nixpkgs.nixlore.dev>
In-Reply-To: <418212@nixpkgs.nixlore.dev>
References: <418212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418212#issuecomment-2992010200
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That linux-firmware version has broken ucode in it.  
Upstream issue https://gitlab.freedesktop.org/drm/amd/-/issues/4329  
Upstream fix PR: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/587
