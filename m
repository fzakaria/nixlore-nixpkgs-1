From: "makoConstruct" <makoConstruct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch stopped working. "could not find any previously installed systemd-boot (but bootctl doesn't return 1)"
Date: Wed, 20 Dec 2023 21:40:37 +0000
Message-ID: <275365.c1865180478@nixpkgs.nixlore.dev>
In-Reply-To: <275365@nixpkgs.nixlore.dev>
References: <275365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275365#issuecomment-1865180478
X-GitHub-Login: makoConstruct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Is it possible that the addition of --esp-path was the breaking change?)

Nope, that used to be `--path`, but that change was a while ago, and it always had `--path`, and `--path` gets the same non-matching output.
