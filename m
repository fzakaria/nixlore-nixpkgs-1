From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: waydroid service cannot be manually stopped completely (automatically starts again)
Date: Thu, 15 Aug 2024 20:04:09 +0000
Message-ID: <334687.c2292114348@nixpkgs.nixlore.dev>
In-Reply-To: <334687@nixpkgs.nixlore.dev>
References: <334687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334687#issuecomment-2292114348
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waydroid now uses the following systemd service by default: https://github.com/waydroid/waydroid/blob/main/systemd/waydroid-container.service guess ExecStop and ExecStopPost are redundant.
