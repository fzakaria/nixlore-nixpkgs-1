From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.enamlx: 0.6.2 -> 0.6.4
Date: Mon, 26 Feb 2024 08:09:56 +0000
Message-ID: <291439.r1900185009@nixpkgs.nixlore.dev>
In-Reply-To: <291439@nixpkgs.nixlore.dev>
References: <291439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291439#pullrequestreview-1900185009
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

inkcut still starts.
```
/nix/store/h6j0ir747k3g3j25pd1nfzv77crnzmwc-python3.11-atom-0.10.4/lib/python3.11/site-packages/atom/meta/atom_meta.py:554: MissingMemberWarning: _default_ method _default_protocol on class 'Device' does not match any member defined on the Atom object. Existing members are: {'name': <atom.scalars.Str object at 0x7fffe5bcb290>, 'manufacturer': <atom.scalars.Str object at 0x7fffe5bcb350>, 'model': <atom.scalars.Str object at 0x7fffe5bcb410>, 'custom': <atom.scalars.Bool object at 0x7fffe7f9f6a0>, 'area': <atom.instance.Instance object at 0x7fffe7f9fb00>, 'declaration': <atom.typed.Typed object at 0x7fffe7f9f740>, 'protocols': <atom.list.List object at 0x7fffe7fcbed0>, 'transports': <atom.list.List object at 0x7fffe5c9c040>, 'filters': <atom.list.List object at 0x7fffe5c9c0f0>, 'connection': <atom.instance.Instance object at 0x7fffe7f9f9c0>, 'jobs': <atom.list.List object at 0x7fffe5c9c1a0>, 'queue': <atom.list.List object at 0x7fffe5c9c250>, 'job': <atom.instance.Instance object at 0x7fffe7f9fc40>, 'config': <atom.instance.Instance object at 0x7fffe7f9fce0>, 'position': <atom.containerlist.ContainerList object at 0x7fffe5c9c300>, 'origin': <atom.containerlist.ContainerList object at 0x7fffe5c9c3b0>, 'busy': <atom.scalars.Bool object at 0x7fffe7f9fe20>, 'status': <atom.scalars.Str object at 0x7fffe5bcb4d0>}
```
This is suspicious but does not look related

Reviewed-by: raboof <raboof@users.noreply.github.com>
