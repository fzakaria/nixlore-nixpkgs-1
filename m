From: "nfroger" <nfroger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Sat, 01 Feb 2025 11:34:25 +0000
Message-ID: <336988.c2628916383@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2628916383
X-GitHub-Login: nfroger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's that easy. I'm not very familiar with polkit but from what I understand I don't think we can use it here because NixOS doesn't use systemd-hostnamed. I'm guessing sudo is one way to go but that means we have to patch the hook or wrap hostname.
