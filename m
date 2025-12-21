From: "rolfschr" <rolfschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: passt not in service path
Date: Sun, 21 Dec 2025 06:27:30 +0000
Message-ID: <400643.c3678511548@nixpkgs.nixlore.dev>
In-Reply-To: <400643@nixpkgs.nixlore.dev>
References: <400643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400643#issuecomment-3678511548
X-GitHub-Login: rolfschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
systemd.services.libvirtd.path = [
    pkgs.qemu
    pkgs.netcat
    pkgs.passt
];
```
