From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf with nativeMessagingHosts
Date: Sun, 30 Mar 2025 09:45:15 +0000
Message-ID: <374882.c2764476547@nixpkgs.nixlore.dev>
In-Reply-To: <374882@nixpkgs.nixlore.dev>
References: <374882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374882#issuecomment-2764476547
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a temporary workaround, the "normal" (non-Nix-)installation of passff works. It consists of running a script that places the correct files into the home directory where librewolf/firefox finds them. Probably adaptable to other messaging hosts.

https://codeberg.org/PassFF/passff-host/releases/download/latest/install_host_app.sh
