From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.14
Date: Sat, 03 May 2025 12:22:31 +0000
Message-ID: <396716.c2848604871@nixpkgs.nixlore.dev>
In-Reply-To: <396716@nixpkgs.nixlore.dev>
References: <396716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396716#issuecomment-2848604871
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also affected.

Here I attach the full build logs: [hrvnqr7v6xmjj88i9figjvh3lk9swgrk-nvidia-open-6.14.3-565.77.drv.log](https://github.com/user-attachments/files/20023267/hrvnqr7v6xmjj88i9figjvh3lk9swgrk-nvidia-open-6.14.3-565.77.drv.log)

My system flake: `gitlab:moduon/islands/e27703965258ed13b59276af7984d2015f71a589#iceland`

FWIW there's one error sentence in the logs:

```
In file included from /nix/store/7c3psrj4kazbzd5fjizyxxpmm6bn82nz-linux-zen-6.14.3-dev/lib/modules/6.14.3-zen1/source/include/linux/module.h:22,
                 from nvidia/nv.c:24:
nvidia/nv.c:130:18: error: expected ',' or ';' before 'DMA_BUF'
  130 | MODULE_IMPORT_NS(DMA_BUF);
      |                  ^~~~~~~
```

So could that mean that there's a syntax error in the source code?
