From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: apply patch for CVE-2023-45866
Date: Thu, 07 Dec 2023 12:50:04 +0000
Message-ID: <272672.c1845286903@nixpkgs.nixlore.dev>
In-Reply-To: <272672@nixpkgs.nixlore.dev>
References: <272672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272672#issuecomment-1845286903
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option would be to set `hardware.bluetooth.input.General.ClassicBondedOnly = true;` by default. But as this patch will be in the next release, I think it's easier to patch it this way.
