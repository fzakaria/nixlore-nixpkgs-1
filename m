From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OVMF: remove invalid `assert` on SMM
Date: Fri, 01 Mar 2024 21:12:49 +0000
Message-ID: <292636.c1973925327@nixpkgs.nixlore.dev>
In-Reply-To: <292636@nixpkgs.nixlore.dev>
References: <292636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292636#issuecomment-1973925327
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is failing on aarch64

```
machine: must succeed: sbctl sign /boot/EFI/systemd/systemd-bootx64.efi
machine # /boot/EFI/systemd/systemd-bootx64.efi does not exist
```
