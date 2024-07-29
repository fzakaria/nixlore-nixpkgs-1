From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: make gdm-password pam config in line with upstream
Date: Mon, 29 Jul 2024 14:08:12 +0000
Message-ID: <330721.c2256047451@nixpkgs.nixlore.dev>
In-Reply-To: <330721@nixpkgs.nixlore.dev>
References: <330721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330721#issuecomment-2256047451
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`login` should already include gnome-keyring so this looks redundant to me.
