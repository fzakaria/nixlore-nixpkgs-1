From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: fix ARM build
Date: Mon, 02 Jun 2025 19:50:45 +0000
Message-ID: <413319.c2932226654@nixpkgs.nixlore.dev>
In-Reply-To: <413319@nixpkgs.nixlore.dev>
References: <413319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413319#issuecomment-2932226654
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built against master:

```console
$ nix build '.#pkgsCross.armv7l-hf-multiplatform.libtheora' --print-out-paths
/nix/store/liyglvmpmg19mlc8dfkpwsy59wanxj57-libtheora-armv7l-unknown-linux-gnueabihf-1.2.0
```

Should be good if OfBorg is happy
