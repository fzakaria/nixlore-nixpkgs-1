From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_proxmox-backup-client_3.2.2_=E2=86=92_3.3.2?= =?utf-8?q?-1?=
Date: Tue, 24 Dec 2024 00:23:45 +0000
Message-ID: <367730.c2560465137@nixpkgs.nixlore.dev>
In-Reply-To: <367730@nixpkgs.nixlore.dev>
References: <367730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367730#issuecomment-2560465137
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is marked as -1 on their website. 

Again, this is something **specific to Debian packaging**, also known as _revision_ in Debian terms. See also: https://www.debian.org/doc/debian-policy/ch-controlfields.html#version

Upstream always packages with Debian in mind. 

> anyway, 3.3.2 has been out for a while... 

Yes, and it has been updated in nixpkgs very soon after. It is the **exact same** package.

> packages on other platforms also have that numbering sometimes

As Debian and derivaties are very widespread (e.g. Ubuntu is just Debian repackaged).

Please note; that in nixpkgs, we do not adhere to distro-specific conventions of _other_ distributions - for very obvious reasons.
