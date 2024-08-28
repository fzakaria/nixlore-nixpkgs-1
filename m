From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxc: added option for unprivileged containers
Date: Wed, 28 Aug 2024 13:26:01 +0000
Message-ID: <310088.c2315316037@nixpkgs.nixlore.dev>
In-Reply-To: <310088@nixpkgs.nixlore.dev>
References: <310088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310088#issuecomment-2315316037
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this fell off my radar. I rebased to fix the conflict, formatted, and fixed the tests as needed.

x86
/nix/store/c8ggxyv0jfshwak7785k2ihzjsjhxhf4-vm-test-run-container-legacy-init
/nix/store/rnsppwxg14cd7mdxiismk5qa40f948cc-vm-test-run-container-systemd-init
/nix/store/jcb4a5b37064h8pzasbpmggv6rjvlq63-vm-test-run-lxc-container-unprivileged
/nix/store/rcj8vx0dkcji9pca1fzk619qy4g700qp-vm-test-run-lxd-container

aarch64
/nix/store/jfb0ywgrzqn1q7qp93vj28kjcx7jb7az-vm-test-run-container-legacy-init
/nix/store/cl77247rz459i9jibshhyfr98z193vfx-vm-test-run-container-systemd-init
/nix/store/il194b5j0lpzb0znii04hf8znqcla5rq-vm-test-run-lxc-container-unprivileged
/nix/store/9kzrdcnp9566993cjzgrsb4pqn26gk05-vm-test-run-lxd-container
