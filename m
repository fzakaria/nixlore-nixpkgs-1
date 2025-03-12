From: "rustikus" <rustikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers.containers: podman rootless not working
Date: Wed, 12 Mar 2025 08:00:54 +0000
Message-ID: <389088.c2716974557@nixpkgs.nixlore.dev>
In-Reply-To: <389088@nixpkgs.nixlore.dev>
References: <389088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389088#issuecomment-2716974557
X-GitHub-Login: rustikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you also reproduce this in a VM? I.e. you could try
> 
> {
>   vmname = {
>     # Nixos config to trigger the problem
>   };
> }
> 
> then
> 
> ```
> NIX_PATH=nixpkgs=/path/to/the/nixpkgs/you/use nixos-build-vms vm.nix
> ```
> That way I could reuse the expression and debug.
> 

Sure, I will try but it might take me some time as I am quite new to NixOS. :)

> > If I create /run/redis manually, the command works. But the systemd service still fails with systemd[1]: podman-redis.service: Failed with result 'protocol'.
> 
> Is this the only line from systemd you get?

Yes, unfortunately this is all I can see in the logs.
