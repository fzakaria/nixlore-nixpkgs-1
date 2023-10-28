From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluedevil-wizard coredumps when trying to connect to airpods
Date: Sat, 28 Oct 2023 10:05:06 +0000
Message-ID: <263935.c1783767144@nixpkgs.nixlore.dev>
In-Reply-To: <263935@nixpkgs.nixlore.dev>
References: <263935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263935#issuecomment-1783767144
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not use bluez and the issue is that the device doesn't even connect correctly in the first place (so no pipewire logs). I was eventually able to get it working just now by using blueman-manager and disconnecting, removing, untrusting, reconnecting and repairing (in that order, via the blueman-manager gui).
