From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Wayland] Fcitx5 module should NOT set *_IM_MODULE env variables (likely same thing for IBus)
Date: Tue, 28 Nov 2023 14:22:32 +0000
Message-ID: <270432.c1829941736@nixpkgs.nixlore.dev>
In-Reply-To: <270432@nixpkgs.nixlore.dev>
References: <270432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270432#issuecomment-1829941736
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mostly impossible to detect if the user is currently using the plasma wayland session (unless with some custom profile scripts). Maybe we should add an option allowing disabling the automatic configuration of these environment variables.
