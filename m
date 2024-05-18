From: "shmu26" <shmu26@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-workstation
Date: Sat, 18 May 2024 18:08:48 +0000
Message-ID: <310121.c2118904918@nixpkgs.nixlore.dev>
In-Reply-To: <310121@nixpkgs.nixlore.dev>
References: <310121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310121#issuecomment-2118904918
X-GitHub-Login: shmu26
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

" I used to use the latest kernel, but switched to LTS because of frequent problems with VMware kernel modules."
If you want a more recent kernel, the Zen kernel package seems to work well with Vmware, just add also the Vmware package specific to Zen: https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=vmware+zen
