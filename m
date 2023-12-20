From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.05: EC2 Instance Status Check failure when using gp3 volumes and enabling cloud-init
Date: Wed, 20 Dec 2023 15:01:01 +0000
Message-ID: <268986.c1864623375@nixpkgs.nixlore.dev>
In-Reply-To: <268986@nixpkgs.nixlore.dev>
References: <268986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268986#issuecomment-1864623375
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious if we can replicate the same issue on other cloud-init enabled distros. 

I do think @zimbatm is  onto something with cloud-init having its own DHCP impl. If disabling that fixes the issue we at least know in what direction to look.
