From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Wed, 22 Jan 2025 20:15:08 +0000
Message-ID: <375730.c2608177867@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2608177867
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed for:
```
hardware.nvidia = {
      package = pkgs.linuxPackages_6_13.nvidia_x11; 
};
```

```
hardware.nvidia = {
      package = pkgs.linuxPackages_6_13.nvidia_x11_beta; 
};
```

```
hardware.nvidia = {
      package = pkgs.linuxPackages_latest.nvidia_x11; 
};
```

The same issue for kernel 6_13.
