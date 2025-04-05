From: "lopter" <lopter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing does not start automatically; issue with preset enabled
Date: Sat, 05 Apr 2025 02:42:57 +0000
Message-ID: <320501.c2780154285@nixpkgs.nixlore.dev>
In-Reply-To: <320501@nixpkgs.nixlore.dev>
References: <320501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320501#issuecomment-2780154285
X-GitHub-Login: lopter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how you can get `systemctl status syncthing@frank` to even display anything.

`services.syncthing` does not setup `syncthing@.service` even when `user` is set.
