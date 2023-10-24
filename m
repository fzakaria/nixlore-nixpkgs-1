From: "Brogolem35" <Brogolem35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Tue, 24 Oct 2023 11:14:01 +0000
Message-ID: <287764.c1937002639@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002639
X-GitHub-Login: Brogolem35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try uninstalling nix with pacman and installing it again with [the determinate installer](https://github.com/DeterminateSystems/nix-installer)? It allows you to uninstall very easily again, so if you do want to run the version packaged by Arch, you can still do that later.  

I tried both the official Nix installer and the one from Determinate Systems before trying to install the programs I mentioned, and both of them crashed during the installation. I am don't know the reason why they crashed but I didn't bother, as the one that Arch shipped was installed successfully. And I now I don't want to uninstall Nix, as it may delete or corrupt my pgadmin4 configurations. But I may try them again in a VM and comeback with the results.
