From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OVMF `passthru.firmware`: MMIO emulation failed
Date: Mon, 13 Jan 2025 13:18:12 +0000
Message-ID: <373416.c2587083851@nixpkgs.nixlore.dev>
In-Reply-To: <373416@nixpkgs.nixlore.dev>
References: <373416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373416#issuecomment-2587083851
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckgxrg-salt: Please add the following line to your `xl.cfg` and try running the domain again:
```toml
bios_path_override = '/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-OVMF-VERSION-fd/FV/OVMF.fd'
```
(Naturally, it should point to a valid store path. The important part is the `OVMF.fd` at the end.)
