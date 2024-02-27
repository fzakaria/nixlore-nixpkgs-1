From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmware-workstation: 17.0.2 -> 17.5.1
Date: Tue, 27 Feb 2024 13:29:17 +0000
Message-ID: <267890.c1966555576@nixpkgs.nixlore.dev>
In-Reply-To: <267890@nixpkgs.nixlore.dev>
References: <267890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267890#issuecomment-1966555576
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @mroi, did you have a chance to check if the tools ISOs are available for you?

I'm not sure why they don't work for me, the [vmware-workstation AUR package](https://aur.archlinux.org/packages/vmware-workstation) seems to register the ISOs the same way, 

If we can't get it working, maybe we should just disable the tools part for now.
No need to waste space if they aren't used.
