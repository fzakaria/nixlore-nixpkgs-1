From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waagent: enable provisioning
Date: Sat, 11 Nov 2023 23:12:25 +0000
Message-ID: <266381.c1806940390@nixpkgs.nixlore.dev>
In-Reply-To: <266381@nixpkgs.nixlore.dev>
References: <266381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266381#issuecomment-1806940390
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AkechiShiro 
1. I use https://github.com/nix-community/nixos-generators to create the vhd file
2. Then I uploaded the vhd file to Azure Blob Storage
3. Then I created a VM Image from the vhd on the Azure Blob Storage
4. Then I created a VM from the VM image
