From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 14 Mar 2024 18:51:27 +0000
Message-ID: <286140.rc1525354192@nixpkgs.nixlore.dev>
In-Reply-To: <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.patch.be909cf5e82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1525354192
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,25 @@ in
> [...]
> +      type = types.nullOr types.str;
> +      description = lib.mdDoc ''
> +        The 128-bit machine ID of the machine, formatted as 32 hexadecimal characters.
> +
> +        You should try to make this ID unique among your machines.
> +        The ID is generated randomly on boot, if it does not already exists.
> +
> +        The currenty machine ID can be found in `/etc/machine-id`.

```suggestion
        The current machine ID can be found in `/etc/machine-id`.
```
