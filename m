From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsswitch.nix breaks internal DNS resolution for OpenVPN3
Date: Sun, 12 Jan 2025 01:25:43 +0000
Message-ID: <339836.c2585534030@nixpkgs.nixlore.dev>
In-Reply-To: <339836@nixpkgs.nixlore.dev>
References: <339836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339836#issuecomment-2585534030
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I don't use openvpn anymore. I didn't have issues like this when I did, though.

> 4. Try to connect to this resource using a browser, or try to ping the resource - it will NOT work and will fail with a DNS resolution error.

Is this reproducible with `resolvectl`? For example, `resolvectl query internal.lan` (where `internal.lan` is something provided by your VPN's DNS)?
