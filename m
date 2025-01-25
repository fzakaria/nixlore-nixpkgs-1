From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirt-guests: add missing dependency on libvirtd.service
Date: Sat, 25 Jan 2025 11:05:51 +0000
Message-ID: <376387.r2573993669@nixpkgs.nixlore.dev>
In-Reply-To: <376387@nixpkgs.nixlore.dev>
References: <376387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376387#pullrequestreview-2573993669
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works nicely on my x86_64 machine with Windows 11 as a guest. Note I also had to set `virtualisation.libvirtd.onShutdown = "shutdown"`, as in my specific case my VM uses VFIO, which makes it incompatible with suspend/resume.

Reviewed-by: andre4ik3 <andre4ik3@users.noreply.github.com>
