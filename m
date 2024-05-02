From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libinput: move out of xserver
Date: Thu, 02 May 2024 23:39:46 +0000
Message-ID: <304902.r2037123032@nixpkgs.nixlore.dev>
In-Reply-To: <304902@nixpkgs.nixlore.dev>
References: <304902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304902#pullrequestreview-2037123032
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module is mostly xserver stuff. We should probably revert this change and create a new module that does just the udev install.
