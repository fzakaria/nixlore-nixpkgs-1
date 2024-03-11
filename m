From: "b-eyselein" <b-eyselein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ondsel: init at 2024.1.0
Date: Mon, 11 Mar 2024 10:20:37 +0000
Message-ID: <284996.c1988066030@nixpkgs.nixlore.dev>
In-Reply-To: <284996@nixpkgs.nixlore.dev>
References: <284996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284996#issuecomment-1988066030
X-GitHub-Login: b-eyselein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an option `extraPkgs` for `appimageTools.wrapType2` that is probably what we've got to use. But the default mesa version on `nixos-stable` (23.11) is `23.1.9`, while some comments on the issue claim that `23.2.1-2` works...

As far as I can tell we'd also have to build mesa ourselves to get an older version, which seems a bit excessive...
