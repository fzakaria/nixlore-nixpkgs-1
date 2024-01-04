From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fcitx5: allow using the wayland frontend instead of the fcitx5 one
Date: Thu, 04 Jan 2024 21:12:05 +0000
Message-ID: <278765.c1877766295@nixpkgs.nixlore.dev>
In-Reply-To: <278765@nixpkgs.nixlore.dev>
References: <278765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278765#issuecomment-1877766295
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should there be a way to use `QT_IM_MODULE=fcitx` without `GTK_IM_MODULE=fcitx`?

You can set `environment.variables.QT_IM_MODULE` manually.
