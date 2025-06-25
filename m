From: "interru" <interru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Wed, 25 Jun 2025 19:59:46 +0000
Message-ID: <419838.c3005977461@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3005977461
X-GitHub-Login: interru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the final result is the same. My monitor turns off entirely after boot and remains off regardless of what I do physically on console or remotely by restarting services. Broken either way though.

Same behavior on my end. Also using RX 9070 XT.

It should apparently be fixed with https://gitlab.com/kernel-firmware/linux-firmware/-/commit/cbbce56d6dcc1ec8fb485dfb92c68cb9acd51410 according to https://gitlab.freedesktop.org/drm/amd/-/issues/4348

I will test it.
