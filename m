From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: remove hard coding path to module dir
Date: Mon, 10 Mar 2025 16:42:21 +0000
Message-ID: <387642.c2711204484@nixpkgs.nixlore.dev>
In-Reply-To: <387642@nixpkgs.nixlore.dev>
References: <387642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387642#issuecomment-2711204484
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, what I mean is, keep everything you had in 9ee215b but change the --with-moduledir paths to $out/lib/dovecot (or $out/lib/dovecot/modules if you will, not sure why you changed that, is there something else in $out/lib/dovecot?)
