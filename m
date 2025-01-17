From: "Judafa" <Judafa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/Nvidia: Cant use GPU in a X session
Date: Fri, 17 Jan 2025 09:23:07 +0000
Message-ID: <374387.c2597789173@nixpkgs.nixlore.dev>
In-Reply-To: <374387@nixpkgs.nixlore.dev>
References: <374387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374387#issuecomment-2597789173
X-GitHub-Login: Judafa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes @eclairevoyant here it is

[juliend@nixos:~]$ nix --experimental-features "flakes nix-command" run github:eclairevoyant/pcids
PCI:0:2:0
	Intel Corporation [8086]
	Meteor Lake-P [Intel Arc Graphics] [7d55]
PCI:1:0:0
	NVIDIA Corporation [10de]
	AD107GLM [RTX 2000 Ada Generation Laptop GPU] [28b8]
