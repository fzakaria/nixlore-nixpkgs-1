From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Off-grid nixpkgs feature
Date: Tue, 16 Apr 2024 18:49:50 +0000
Message-ID: <300669.c2059729911@nixpkgs.nixlore.dev>
In-Reply-To: <300669@nixpkgs.nixlore.dev>
References: <300669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300669#issuecomment-2059729911
X-GitHub-Login: pete3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpds thanks. I have been occupied by other work projects, but I have the end goal of being able to deploy and rebuild flake based NixOS system configurations on air-gapped systems. Proxies and SSH based deployments help where you are allowed to have internet connected systems deploy configurations to offline systems, but I have not found a way to do truly air-gapped deployments. 

To give a comparison, I have previously used tools like Apt Offline https://github.com/rickysarraf/apt-offline for Debian based systems to update packages on air-gapped systems.
