From: "parasew" <parasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adguardhome: misleading assertion message
Date: Sun, 04 Aug 2024 07:33:18 +0000
Message-ID: <318460.c2267395001@nixpkgs.nixlore.dev>
In-Reply-To: <318460@nixpkgs.nixlore.dev>
References: <318460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318460#issuecomment-2267395001
X-GitHub-Login: parasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meanwhile this has changed again, and bind_host and bind_port are only valid up to v0.107.33. Since v0.107.36 the correct configuration is via settings.http.address (see the[ AdguardHome Wiki](https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file) for more information)
