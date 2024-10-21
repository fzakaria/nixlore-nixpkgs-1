From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: bugfix - added missing glib
Date: Mon, 21 Oct 2024 14:16:29 +0000
Message-ID: <343300.c2426817533@nixpkgs.nixlore.dev>
In-Reply-To: <343300@nixpkgs.nixlore.dev>
References: <343300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343300#issuecomment-2426817533
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-vdp thanks for the merge!

The following error is logged by borg:
```
error: a 'x86_64-linux' with features {} is required to build '/nix/store/884s2vvfhsqhi022n58nz97arrv625hp-append-initrd-secrets.drv', but I am a 'x86_64-darwin' with features {benchmark, big-parallel, nixos-test}
```

To me this either seems to be an upstream issue, or a build-node one. Thus, I would not disable it on this package but hope that it will get fixed in general. Sadly I can't help with that since I neither own a mac, nor the necessary rights on borg.
