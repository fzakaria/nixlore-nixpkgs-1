From: "piwicode" <piwicode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 25.05 oci-containers.containers: Fails to start containers that use Podman in rootless mode.
Date: Tue, 26 Aug 2025 07:32:14 +0000
Message-ID: <410857.c3222974212@nixpkgs.nixlore.dev>
In-Reply-To: <410857@nixpkgs.nixlore.dev>
References: <410857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410857#issuecomment-3222974212
X-GitHub-Login: piwicode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see `Delegated=yes` when I run `systemctl cat` on regular oci-container services on NixOS 25.05.
Indeed the "-service" should be taken out in my previous comment.  I tried again and I think I just observed flakiness.
