From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZeroTier One: ERROR: unable to parse local.conf (root element is not a JSON object)
Date: Mon, 01 Jul 2024 11:27:33 +0000
Message-ID: <322083.c2199896161@nixpkgs.nixlore.dev>
In-Reply-To: <322083@nixpkgs.nixlore.dev>
References: <322083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322083#issuecomment-2199896161
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe a systemd-tmpfiles rule that deletes this file that is only enable `lib.mkIf services.zerotierone.localConf == null`?
