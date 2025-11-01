From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: switch to UKI from bzImage
Date: Sat, 01 Nov 2025 18:28:00 +0000
Message-ID: <413039.c3476652222@nixpkgs.nixlore.dev>
In-Reply-To: <413039@nixpkgs.nixlore.dev>
References: <413039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413039#issuecomment-3476652222
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What benefit are you expecting to get out of a UKI? Limine is already verifying all the same contents that a UKI would by embedding the hashes of components in the config file and embedding the hash of the config file in the signed boot loader, IIUC.
