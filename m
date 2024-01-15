From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite: polkit policy actions not registered
Date: Mon, 15 Jan 2024 20:12:33 +0000
Message-ID: <280826.c1892719347@nixpkgs.nixlore.dev>
In-Reply-To: <280826@nixpkgs.nixlore.dev>
References: <280826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280826#issuecomment-1892719347
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
>     environment.systemPackages = with pkgs; [
>       # fix pcscd
>       pcscliteWithPolkit.out
>     ];
> ```

This unbroke `gpg` and yubikeys for me as well

Cc: @marsam @anthonyroussel (https://github.com/NixOS/nixpkgs/pull/272529)
