From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs28-macport: incorporate security patches
Date: Wed, 27 Mar 2024 11:26:31 +0000
Message-ID: <299316.r1963040070@nixpkgs.nixlore.dev>
In-Reply-To: <299316@nixpkgs.nixlore.dev>
References: <299316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299316#pullrequestreview-1963040070
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I cannot comment on Emacs macport, but I trust its maintainer @Atemu . Diff looks good and the CI error[1] is irrelevant. So let's merge this. 

[1]: `error: a 'x86_64-linux' with features {} is required to build '/nix/store/jb9c39a65i2s6paj6inwjx7crjywgky9-builder.pl.drv', but I am a 'aarch64-darwin' with features {benchmark, big-parallel, nixos-test}`

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
