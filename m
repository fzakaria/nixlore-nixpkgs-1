From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.12.16 -> 0.13.2
Date: Fri, 11 Oct 2024 00:00:08 +0000
Message-ID: <347819.c2406250183@nixpkgs.nixlore.dev>
In-Reply-To: <347819@nixpkgs.nixlore.dev>
References: <347819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347819#issuecomment-2406250183
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@getchoo @techknowlogick I might need some help with this one, getting some build errors that I don't understand

```bash
building '/nix/store/l7cql4iy503yh5s0fh8vf4m2h04f5ai2-cargo-vendor-dir.drv'...
ln: failed to create symbolic link '/nix/store/l66xlgix7nfdv9p3sx3ck1qmyswyy8m7-cargo-vendor-dir/gix-attributes-0.22.5/akqzgppwk6adz7z32y3mhcm6fydlz9s7-gix-attributes-0.22.5': Permission denied
error: builder for '/nix/store/l7cql4iy503yh5s0fh8vf4m2h04f5ai2-cargo-vendor-dir.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/l66xlgix7nfdv9p3sx3ck1qmyswyy8m7-cargo-vendor-dir/gix-attributes-0.22.5/akqzgppwk6adz7z32y3mhcm6fydlz9s7-gix-attributes-0.22.5': Permission denied
       For full logs, run 'nix log /nix/store/l7cql4iy503yh5s0fh8vf4m2h04f5ai2-cargo-vendor-dir.drv'.
error: 1 dependencies of derivation '/nix/store/zc2qxzysj23f7ny4s4a7qa0309iv9yrq-gitbutler-0.13.0.drv' failed to build
```

heading to bed now, but would appreciate if you guys could give some idea where I should look
