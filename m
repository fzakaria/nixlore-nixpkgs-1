From: "AWildLeon" <AWildLeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/Technitium_DNS_Server:_=E2=80=9Caccess_denied?= =?utf-8?q?=E2=80=9D_at_/var/lib/technitium-dns-server?=
Date: Fri, 02 Oct 2026 17:58:56 +0000
Message-ID: <416320.c5958244150@nixpkgs.nixlore.dev>
In-Reply-To: <416320@nixpkgs.nixlore.dev>
References: <416320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416320#issuecomment-5958244150
X-GitHub-Login: AWildLeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FabianRig 

No, i cant when using all the defaults.

The files beeing owned by user "nobody" and group "nogroup" is completely fine and expected behavior.

I'd like a output of the following commands if this is still a issue (from one that has the issue):
- mount
- ls -la /var/lib
- ls -la /var/lib/private
