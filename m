From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Sun, 04 Jan 2026 18:04:08 +0000
Message-ID: <267101.c3708297801@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-3708297801
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As another argument for fixing this, cosmic desktop relies on localectl to populate the available locales: https://github.com/pop-os/cosmic-settings/blob/2a3d0691c74aa7ed2900c9ff6dea60df6124f53f/cosmic-settings/src/pages/time/region.rs#L799-L803

Same for KDE/Plasma. As of 25.11, @csarn workaround still required to set localization settings other then English.

https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2677156033

@eliasp , any news on this effort? Are you still giving it a try or would you like someone else to continue on this?
