From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] add withMailUtils option for Emacs
Date: Sat, 24 Feb 2024 12:06:52 +0000
Message-ID: <291017.c1962341292@nixpkgs.nixlore.dev>
In-Reply-To: <291017@nixpkgs.nixlore.dev>
References: <291017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291017#issuecomment-1962341292
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we may not need the `--with-mailutils` line as that would be the default if `mailutils` is found.

It's better to do this explicitly. It also means the reverse; mailutils is explicitly *disabled* when this is turned off, even if it's found.
