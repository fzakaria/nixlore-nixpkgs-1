From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs boot decryption wont work with initrd.systemd enabled
Date: Wed, 19 Jun 2024 19:52:45 +0000
Message-ID: <320540.c2179380595@nixpkgs.nixlore.dev>
In-Reply-To: <320540@nixpkgs.nixlore.dev>
References: <320540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320540#issuecomment-2179380595
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is very likely a _duplicate_ of #317901 but we need to see the actual nixos configs from @onny to know for sure.

you're right, i was using the full device path which didn't work. switching to UUID schema fixed it
