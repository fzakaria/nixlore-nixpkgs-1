From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt-guests: add missing dependency on libvirtd.service
Date: Sat, 25 Jan 2025 13:38:27 +0000
Message-ID: <376387.c2613969152@nixpkgs.nixlore.dev>
In-Reply-To: <376387@nixpkgs.nixlore.dev>
References: <376387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376387#issuecomment-2613969152
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works nicely on my x86_64 machine with Windows 11 as a guest.

Thanks for testing / review.

> Note I also had to set `virtualisation.libvirtd.onShutdown = "shutdown"`, as in my specific case my VM uses VFIO, which makes it incompatible with suspend/resume.

Yes, I learned the same. It makes sense when you think about it.
