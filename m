From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] android-studio: add libsecret to allow for os keyring access; OWNERS: take ownership of android things
Date: Wed, 28 May 2025 17:08:18 +0000
Message-ID: <411798.c2917040116@nixpkgs.nixlore.dev>
In-Reply-To: <411798@nixpkgs.nixlore.dev>
References: <411798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411798#issuecomment-2917040116
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gromif please test this PR:

you can do so by running:

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/refs/pull/411798/merge#android-studio
```
