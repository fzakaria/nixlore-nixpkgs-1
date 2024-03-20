From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jfsutils: not reproducible
Date: Wed, 20 Mar 2024 18:25:30 +0000
Message-ID: <276433.c2010316241@nixpkgs.nixlore.dev>
In-Reply-To: <276433@nixpkgs.nixlore.dev>
References: <276433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276433#issuecomment-2010316241
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully reproduced on 23.11, in less than 10 minutes

`error: derivation '/nix/store/k4rj6a31jhwby9b63r8ldf5pjvb7c3z1-jfsutils-1.1.15.drv' may not be deterministic: output '/nix/store/8k8k7bzwbq32876qfv07dqwxdzi89khg-jfsutils-1.1.15' differs from '/nix/store/8k8k7bzwbq32876qfv07dqwxdzi89khg-jfsutils-1.1.15.check'`
