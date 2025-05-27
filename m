From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxc: fix nvidia runtime hook
Date: Tue, 27 May 2025 18:29:25 +0000
Message-ID: <411282.r2872127030@nixpkgs.nixlore.dev>
In-Reply-To: <411282@nixpkgs.nixlore.dev>
References: <411282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411282#pullrequestreview-2872127030
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

aarch64-linux
```
𑁱 nom build -f . nixosTests.incus.container nixosTests.lxd.container --print-out-paths
Finished at 18:28:51 after 34s
/nix/store/bfsp8q3rlq0ka6xdb3mmx37q6hiiv94v-vm-test-run-incus
/nix/store/r8bm2nbcd5w3w6nj084p8gfr51a40sr2-vm-test-run-lxd-container
```

x86_64-linux
```
𑁱 nom build -f . nixosTests.incus.container nixosTests.lxd.container --print-out-paths
Finished at 14:29:07 after 54s
/nix/store/wl9q5npdb3pr0s78j8g0y9vx9sazkbk2-vm-test-run-incus
/nix/store/y8hmnpal4hyzmwclnmfk125wxp2ykdhf-vm-test-run-lxd-container
```

incus-lts tests are failing on per-instance lxcfs, but this is true on master as well.

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
