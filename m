From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixUnstable deprecation
Date: Mon, 01 Jul 2024 07:02:50 +0000
Message-ID: <323711.c2199390506@nixpkgs.nixlore.dev>
In-Reply-To: <323711@nixpkgs.nixlore.dev>
References: <323711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323711#issuecomment-2199390506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is either issue with your config, in which case you should just replace the `nixUnstable` attribute, or with one of your flake inputs, in which case you should get them to fix it/update them. Either way, it is not a Nixpkgs bug.

Try checking if you have `nixUnstable` anywhere in your flake or sources of your flake input. Also please run the command with `--show-trace` as suggested by the error message for more info.
