From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Smassh: 3.1.6 -> 3.1.7
Date: Sun, 09 Nov 2025 23:46:35 +0000
Message-ID: <412980.r3440441726@nixpkgs.nixlore.dev>
In-Reply-To: <412980@nixpkgs.nixlore.dev>
References: <412980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412980#pullrequestreview-3440441726
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got hash mismatch errors trying to build

```
warning: unknown setting 'lazy-trees'
error: hash mismatch in fixed-output derivation '/nix/store/0nd1hvs2apfk0dj8s2xgnc1anf6zyjjz-source.drv':
         specified: sha256-NqeOeyzVn+hBPX+76A0hMBezPQqDNFZsHBSaRtsrfrA=
            got:    sha256-i04DzsurF6sMMBHZjBOrkKKmkn6Nt6uF27QXABE3igg=
error: Cannot build '/nix/store/pvjpwdcl96n2ny9219lkdhn53fcr7f7c-smassh-3.1.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b3cz2s9c0z890rx49hdzkpv1bdask99v-smassh-3.1.7-dist
         /nix/store/qf50wkycsyss46577f2ay0y5r12jk3y3-smassh-3.1.7
error: Cannot build '/nix/store/3x1zg7vr0m1snan96k4b1rim0y7b5n31-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7xz134nvdz549683k2an85q99flvpkn9-review-shell
```
