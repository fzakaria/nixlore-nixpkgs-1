From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cisco Secure Client
Date: Mon, 20 Nov 2023 14:59:55 +0000
Message-ID: <265443.c1819229031@nixpkgs.nixlore.dev>
In-Reply-To: <265443@nixpkgs.nixlore.dev>
References: <265443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265443#issuecomment-1819229031
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MordragT Is this issue related to https://gitlab.com/openconnect/openconnect/-/issues/665? Do your connect attempts fail with a 404 error? Try to run openconnect directly (e.g. via nix-shell) and add `--useragent=AnyConnect`. New Cisco AnyConnect servers seem to require a user agent string that starts with `AnyConnect`.
> 
> If that indeed solved your problem, then you may also try the 1.2.10 release or later of networkmanager-openconnect, which allows you to pass the user agent from the dialog GUI. This particular release is currently only in nixpkgs-unstable; the one in nixpkgs-23.05 is too old (1.2.8).
> 
> Some may also want to track https://gitlab.com/openconnect/openconnect/-/merge_requests/497, which changes the default user agent in openconnect, so that it won't be necessary to pass `--useragent`.

Thank you so much that was exactly why it wasn't working. Should I still keep this open ? For my use case openconnect is now fine.
