From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Mon, 30 Sep 2024 11:58:37 +0000
Message-ID: <345248.c2382987367@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2382987367
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason this is still failing for me with:

```
exporting https://github.com/gfx-rs/rspirv (rev b969f175d5663258b4891e44b76c1544da9661ab) into /nix/store/agddc2q43bmn322d0gfhanqlpr2qzz9m-rspirv-b969f17
Initialized empty Git repository in /nix/store/agddc2q43bmn322d0gfhanqlpr2qzz9m-rspirv-b969f17/.git/
fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
fatal: unable to access 'https://github.com/gfx-rs/rspirv/': OpenSSL/3.0.14: error:16000069:STORE routines::unregistered scheme
Unable to checkout b969f175d5663258b4891e44b76c1544da9661ab from https://github.com/gfx-rs/rspirv.
```

I thought https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2381351217 would have fixed it 🤔
