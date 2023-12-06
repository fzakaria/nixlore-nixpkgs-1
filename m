From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cuneiform (1.1.0) broken on 23.11 and unstable
Date: Wed, 06 Dec 2023 15:28:11 +0000
Message-ID: <272319.c1843113941@nixpkgs.nixlore.dev>
In-Reply-To: <272319@nixpkgs.nixlore.dev>
References: <272319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272319#issuecomment-1843113941
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR https://github.com/NixOS/nixpkgs/pull/272491 should fix this. can you verify that the change works for you?
```console
nix run github:NixOS/nixpkgs/3c3ba95ecd37524fc471d5599562ab53a5f61540#cuneiform
```

or

```console
nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/3c3ba95ecd37524fc471d5599562ab53a5f61540.tar.gz -p cuneiform
```
