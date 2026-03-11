From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.torch: broken with config.rocmSupport = true
Date: Wed, 11 Mar 2026 15:47:06 +0000
Message-ID: <268736.c4040166719@nixpkgs.nixlore.dev>
In-Reply-To: <268736@nixpkgs.nixlore.dev>
References: <268736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268736#issuecomment-4040166719
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsRocm.python3Packages.torch build works and sees regular fixes like #457612, is [built by hydra](https://hydra.nixos.org/job/nixos/unstable/nixpkgs.pkgsRocm.python3Packages.torch.x86_64-linux).

https://github.com/user-attachments/assets/8f128197-8cf9-437b-9236-a547d7691374
