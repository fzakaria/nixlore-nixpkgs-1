From: "khankul" <khankul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nekoray: sing-box TUN doesn't work
Date: Tue, 27 Aug 2024 03:48:13 +0000
Message-ID: <337578.c2311513799@nixpkgs.nixlore.dev>
In-Reply-To: <337578@nixpkgs.nixlore.dev>
References: <337578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337578#issuecomment-2311513799
X-GitHub-Login: khankul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to make sing-box TUN work by disabling "Internal Tun" in the TUN settings. I am not aware of any security implications of this. It seems to be enabled by default in nekoray, so it's probably supposed to work.
