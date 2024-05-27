From: "0x42697262" <0x42697262@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Mon, 27 May 2024 10:45:41 +0000
Message-ID: <310121.c2133204592@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2133204592
X-GitHub-Login: 0x42697262
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, reading this issue, there's no longer a convenient way to install VMWare aside from manually downloading the bundle from Broadcom and manually installing it?

Because setting `virtualization.host.vmware = true;` still fails to fetch the download url from vmware domain.

I can't update my system without having to also update VMWare. Is there a way to skip one nix flake from the update? The thing is I also updated my channel list and my .lock file.
