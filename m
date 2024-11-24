From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gns3-server: can't add VMWare Templates
Date: Sun, 24 Nov 2024 14:51:02 +0000
Message-ID: <343278.c2496043879@nixpkgs.nixlore.dev>
In-Reply-To: <343278@nixpkgs.nixlore.dev>
References: <343278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343278#issuecomment-2496043879
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @anthonyroussel,  
I gave this a try, but it didn’t make a difference. However, adding `vmware-workstation` to the service path as follows allowed it to work, although I wasn’t able to select from the VM list:  

```nix
systemd.services.gns3-server.path = [ pkgs.vmware-workstation ];
```
Do you have any other suggestions?
