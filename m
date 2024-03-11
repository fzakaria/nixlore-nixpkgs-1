From: "MeshVoid" <MeshVoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-deco-01-v2-driver: 3.2.3.230215-1 -> 3.4.9-231023
Date: Mon, 11 Mar 2024 21:25:29 +0000
Message-ID: <267753.c1989472904@nixpkgs.nixlore.dev>
In-Reply-To: <267753@nixpkgs.nixlore.dev>
References: <267753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267753#issuecomment-1989472904
X-GitHub-Login: MeshVoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! I just built a separate boot profile to test the drivers by running **nixos-rebuild boot --profile test-pentablet -I nixpkgs=https://github.com/RadovanSk/nixpkgs-updates/archive/refs/heads/nixos-unstable.zip**. And they work perfectly, everything works as I remember, all the options are there, pen sensitivity, tilt functions hotkeying of buttons on both pen and tablet are working as intended!

![Screenshot from 2024-03-12 03-18-37](https://github.com/NixOS/nixpkgs/assets/35863328/3145cbf9-14f4-4c78-afce-67abc93cd255)

![Screenshot from 2024-03-12 03-19-02](https://github.com/NixOS/nixpkgs/assets/35863328/d5885ad8-4e58-4cff-98bb-bfd3bcfacff8)
