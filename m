From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: 26.0.0 -> 26.0.1
Date: Thu, 17 Oct 2024 15:53:50 +0000
Message-ID: <349286.c2419922892@nixpkgs.nixlore.dev>
In-Reply-To: <349286@nixpkgs.nixlore.dev>
References: <349286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349286#issuecomment-2419922892
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `kc.sh.orig` being kept, is this correct?

```
[nix-shell:~/.cache/nixpkgs-review/pr-349286]$ ls results/keycloak/bin
client  federation-sssd-setup.sh  kcadm.sh  kcreg.sh  kc.sh  kc.sh.orig
```
