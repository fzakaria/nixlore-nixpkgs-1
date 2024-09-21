From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: apply upstream
Date: Sat, 21 Sep 2024 21:59:13 +0000
Message-ID: <284334.c2365334502@nixpkgs.nixlore.dev>
In-Reply-To: <284334@nixpkgs.nixlore.dev>
References: <284334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284334#issuecomment-2365334502
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bb2020 You need to use `mkRenamedOptionModule` when renaming an option.

I would prefer for this to be disabled by default.
