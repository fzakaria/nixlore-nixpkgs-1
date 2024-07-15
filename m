From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ydotool: Unknown key name 'ProtectUser' in section 'Service'
Date: Mon, 15 Jul 2024 02:33:41 +0000
Message-ID: <327156.c2227611969@nixpkgs.nixlore.dev>
In-Reply-To: <327156@nixpkgs.nixlore.dev>
References: <327156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327156#issuecomment-2227611969
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They probably meant to set the `DynamicUser` hardening option, but I would expect that option to cause the service to fail since root is required to access `/dev/uinput`.
