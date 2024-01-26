From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: remove pam_cgfs
Date: Fri, 26 Jan 2024 17:33:47 +0000
Message-ID: <284020.c1912427886@nixpkgs.nixlore.dev>
In-Reply-To: <284020@nixpkgs.nixlore.dev>
References: <284020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284020#issuecomment-1912427886
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's going on with ofborg. I'm still building on aarch64, but x86 works for me...

```
─❯ nix-build -A lxc -A lxc.passthru.tests
/nix/store/nhlq25xdd9jv3ds6yzrbhkjmzbqmmzm8-lxc-5.0.3
/nix/store/r99q6iiaxr41qk9zwifd537vbqd3iahb-vm-test-run-incus-container
```
