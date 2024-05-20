From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs passphrase caching between zpools
Date: Mon, 20 May 2024 07:41:36 +0000
Message-ID: <309823.c2119862330@nixpkgs.nixlore.dev>
In-Reply-To: <309823@nixpkgs.nixlore.dev>
References: <309823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309823#issuecomment-2119862330
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could use the `--keyname` argument in our `systemd-ask-password` call. That's how LUKS passwords are shared in systemd stage 1.
