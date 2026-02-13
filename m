From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 13 Feb 2026 11:10:13 +0000
Message-ID: <404864.c3896604809@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3896604809
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the systemd team will change their approach at this point, they're aware of the limitations of the vmlinux.h approach, they're aware of the limitations of the CO-RE approach. Can we unblock the current approach and work with that until the first hurdles (similar to the psc ones) happen and at that moment, we can leave it to the systemd team to decide how they want to proceed?
