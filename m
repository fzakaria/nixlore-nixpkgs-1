From: "nikololiahim" <nikololiahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: multiple packages: crash on aarch64-linux
Date: Thu, 17 Apr 2025 20:09:48 +0000
Message-ID: <399133.c2813919266@nixpkgs.nixlore.dev>
In-Reply-To: <399133@nixpkgs.nixlore.dev>
References: <399133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399133#issuecomment-2813919266
X-GitHub-Login: nikololiahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE:

Was able to fix qbittorrent crashing by updating to the latest linux  6.14.2 kernel and switching to the master branch of nixpkgs just for the qbittorrent-nox package. If anyone has any insight into why the above happened to me, I'd be more than happy to learn, so don't hesitate to ping me! Closing this for now.
