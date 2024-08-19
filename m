From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Direct firmware load for mediatek/BT_RAM_CODE_MT7961_1a_2_hdr.bin failed with error -2
Date: Mon, 19 Aug 2024 06:39:54 +0000
Message-ID: <315103.c2295778528@nixpkgs.nixlore.dev>
In-Reply-To: <315103@nixpkgs.nixlore.dev>
References: <315103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315103#issuecomment-2295778528
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old Nixpkgs commit method would be best, in case it's something else (e.g. linux-firmware update) that broke this in the meantime.  Try 7e8989a8f354c7dab23b89d0d39a997cfed55917?
