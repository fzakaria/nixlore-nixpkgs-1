From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/coolercontrol: Use user-preferred nvidia package
Date: Wed, 29 May 2024 14:23:38 +0000
Message-ID: <315627.c2137546142@nixpkgs.nixlore.dev>
In-Reply-To: <315627@nixpkgs.nixlore.dev>
References: <315627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315627#issuecomment-2137546142
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `nvidia-settings` work for you, and are you using some more exotic WM/DE setup? After some quick googling, since this involves running `nvidia-settings`, https://discourse.nixos.org/t/issue-getting-nvidia-settings-to-load-on-startup/44032 might be what you're issue is?
