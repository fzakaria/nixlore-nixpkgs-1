From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hot-resize: init
Date: Wed, 11 Dec 2024 09:44:31 +0000
Message-ID: <357523.c2535333200@nixpkgs.nixlore.dev>
In-Reply-To: <357523@nixpkgs.nixlore.dev>
References: <357523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357523#issuecomment-2535333200
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I question the need for such a module. Disk resizing - even if it's just expanding disks - is a dangerous operation; one that I would certainly not trust an automatic `bash` script to do.
> 
> What issue does this solve? Is this issue worth maintaining more templated `bash` that is probably not very extensible?

Hi, @SigmaSquadron 

The module specifically solves the use case of VMs (especially on platforms like Proxmox) where:

Adding disk space is a common and safe operation
The VM continues to run but cannot use the added space without intervention
The resizing process is standardized and well tested

Best Regards
