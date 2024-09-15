From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] zfs.latestCompatibleLinuxPackages selects linux-libre; unable to load proprietary firmware
Date: Sun, 15 Sep 2024 09:01:40 +0000
Message-ID: <341867.c2351481107@nixpkgs.nixlore.dev>
In-Reply-To: <341867@nixpkgs.nixlore.dev>
References: <341867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341867#issuecomment-2351481107
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default kernel was not updated to 6.10, this must be caused by your config. If AMDGPU is broken, there's not much we can do about that but wait for the kernel devs to fix it.
