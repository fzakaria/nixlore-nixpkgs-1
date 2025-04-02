From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.mysql: add galera cluster options
Date: Wed, 02 Apr 2025 19:42:16 +0000
Message-ID: <388978.c2773555921@nixpkgs.nixlore.dev>
In-Reply-To: <388978@nixpkgs.nixlore.dev>
References: <388978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388978#issuecomment-2773555921
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested this manually on a M1: …mariadb_105  …mariadb_106  …mariadb_114  …mariadb_1011

via e.g: ```pc$ sudo ./nix-portable nix run github:6543-forks/nixpkgs/services.mysql_galera-cluster-options#nixosTests.mariadb-galera.mariadb_114.driver```

via asahilinux -> aarch64-linux :tada: 

![image](https://github.com/user-attachments/assets/e0f8a852-5c34-452d-9ecc-f4c7c6d2289e)
