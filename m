From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lintspec: fetch-cargo-vendor-util fails during build
Date: Wed, 26 Feb 2025 22:03:09 +0000
Message-ID: <385366.c2686307349@nixpkgs.nixlore.dev>
In-Reply-To: <385366@nixpkgs.nixlore.dev>
References: <385366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385366#issuecomment-2686307349
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting:

```
#1 The cert is: /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt
#2 The cert is: /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt
cat: /nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt: Operation not permitted
```

Although I unset my environment variable just before running the command, it somehow still goes looking for it in the nix profile. It's getting late here but I'll answer tomorrow if you have any other ideas!
